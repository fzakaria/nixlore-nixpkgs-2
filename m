From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Sun, 18 Jun 2023 12:56:46 +0000
Message-ID: <238378.rc1233277082@nixpkgs.nixlore.dev>
In-Reply-To: <238378@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1233277082
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/omorfi/omorfi.nix b/pkgs/applications/misc/omorfi/omorfi.nix
> @@ -0,0 +1,73 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "flammie";
> +      repo = "omorfi";
> +      rev = "refs/tags/v${version}";
> +      hash = "sha256-UoqdwNWCNOPX6u1YBlnXUcB/fmcvcy/HXbYciVrMBOY=";
> +    };
> +
> +    meta = with lib; {

`maintainers` is missed.
