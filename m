From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] narrowlink: init at 0.1.4
Date: Wed, 16 Aug 2023 22:31:24 +0000
Message-ID: <248723.rc1296498955@nixpkgs.nixlore.dev>
In-Reply-To: <248723.patch.2f10a5fc33ab@nixpkgs.nixlore.dev>
References: <248723@nixpkgs.nixlore.dev> <248723.patch.2f10a5fc33ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248723#discussion_r1296498955
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/narrowlink/default.nix b/pkgs/tools/networking/narrowlink/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, openssl
> +, stdenv
> +, darwin
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "narrowlink";
> +  version = "0.1.2";

0.1.3 is out, but it's fine to leave that for follow-up IMO.
