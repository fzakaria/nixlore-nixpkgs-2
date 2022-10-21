From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimraylib-now: init at 0.15.0
Date: Fri, 21 Oct 2022 13:55:12 +0000
Message-ID: <194822.rc1001820694@nixpkgs.nixlore.dev>
In-Reply-To: <194822.rc998629507@nixpkgs.nixlore.dev>
References: <194822@nixpkgs.nixlore.dev> <194822.rc998629507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194822#discussion_r1001820694
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/nim-packages/nimraylib-now/default.nix b/pkgs/development/nim-packages/nimraylib-now/default.nix
> @@ -0,0 +1,8 @@
> +{ fetchFromGitHub }:
> +
> +fetchFromGitHub {
> +  owner = "greenfork";
> +  repo = "nimraylib_now";
> +  rev = "v0.15.0";
> +  sha256 = "sha256-18YiAzJ46dpD5JN+gH0MWKchZ5YLPBNcm9eVFnyy2Sw";
> +}

Nim library packages can be usuable with just a source checkout, but in this case I would prefer to see some tests or some depender that shows that raylib builds and links fine.
