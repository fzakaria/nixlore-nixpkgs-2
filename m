From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] datree: init at 0.13.4
Date: Mon, 04 Oct 2021 14:12:28 +0000
Message-ID: <140473.rc721405311@nixpkgs.nixlore.dev>
In-Reply-To: <140473.patch.f238222f1bf4@nixpkgs.nixlore.dev>
References: <140473@nixpkgs.nixlore.dev> <140473.patch.f238222f1bf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140473#discussion_r721405311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/datree/default.nix b/pkgs/development/tools/datree/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  ldflags = let t = "sigs.k8s.io/kustomize/api/provenance"; in
> +    [
> +      "-s"
> +      "-X github.com/datreeio/datree/cmd.CliVersion=${version}"
> +    ];
> +
> +  doCheck = false;

Why did you disable them?
