From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivy: init at 0.11.0
Date: Tue, 13 Oct 2020 13:14:54 +0000
Message-ID: <99407.rc503940072@nixpkgs.nixlore.dev>
In-Reply-To: <99407.patch.aa7a16a72f16@nixpkgs.nixlore.dev>
References: <99407@nixpkgs.nixlore.dev> <99407.patch.aa7a16a72f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99407#discussion_r503940072
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/trivy/default.nix b/pkgs/tools/admin/trivy/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "-ldflags="
> +    "-s"
> +    "-w"
> +    "-X main.version=v${version}"
> +  ];
> +
> +  meta = with lib; {
> +    description = "A Simple and Comprehensive Vulnerability Scanner for Containers, Suitable for CI";

No need for "camel-casing" here. And the readability is bad.
