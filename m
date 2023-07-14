From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] evcxr.withPackages for Rust package environments
Date: Fri, 14 Jul 2023 22:22:09 +0000
Message-ID: <236407.rc1264214692@nixpkgs.nixlore.dev>
In-Reply-To: <236407.rc1262975824@nixpkgs.nixlore.dev>
References: <236407@nixpkgs.nixlore.dev> <236407.rc1262975824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236407#discussion_r1264214692
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/evcxr/evcxr.nix b/pkgs/development/interpreters/evcxr/evcxr.nix
> @@ -0,0 +1,62 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "evcxr";
> +    rev = "v${version}";
> +    sha256 = "sha256-s8zM1vxEeJYcRek1rqUmrBfvB2zCAF3iLG8UVA7WABI=";
> +  };
> +
> +  cargoSha256 = "sha256-wMo5Fq6aMiE6kg8mZoz1T3KPwKSdJcej83MB+/GRM5w=";

Done
