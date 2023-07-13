From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] evcxr.withPackages for Rust package environments
Date: Thu, 13 Jul 2023 19:28:30 +0000
Message-ID: <236407.rc1262975579@nixpkgs.nixlore.dev>
In-Reply-To: <236407.patch.ed657bff50fe@nixpkgs.nixlore.dev>
References: <236407@nixpkgs.nixlore.dev> <236407.patch.ed657bff50fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236407#discussion_r1262975579
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/evcxr/evcxr.nix b/pkgs/development/interpreters/evcxr/evcxr.nix
> @@ -0,0 +1,62 @@
> [...]
> +  pname = "evcxr";
> +  version = "0.15.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "evcxr";
> +    rev = "v${version}";
> +    sha256 = "sha256-s8zM1vxEeJYcRek1rqUmrBfvB2zCAF3iLG8UVA7WABI=";

Nit: Since we're touching this, could we opportunistically change this property from `sha256` to `hash`?
