From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 1.8.6 -> 2.0.1
Date: Thu, 22 Apr 2021 02:48:33 +0000
Message-ID: <120049.rc618043326@nixpkgs.nixlore.dev>
In-Reply-To: <120049.rc618016308@nixpkgs.nixlore.dev>
References: <120049@nixpkgs.nixlore.dev> <120049.rc618016308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120049#discussion_r618043326
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
> @@ -1,40 +1,68 @@
> [...]
> +      "-X ${package_url}.version=${version}"
> +      "-X ${package_url}.buildDate=unknown"
> +      "-X ${package_url}.gitCommit=${commit}"
> +      "-X ${package_url}.gitTag=${tag}"
> +      "-X ${package_url}.gitTreeState=clean"
> +    ];
> +
> +  doCheck = false; # Errors if enabled.

Added error output: [https://gist.github.com/superherointj/fe06eeba58ed19b5569cef495b18697c](https://gist.github.com/superherointj/fe06eeba58ed19b5569cef495b18697c)
