From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stacki3: init at 1.0.0
Date: Wed, 23 Feb 2022 15:36:02 +0000
Message-ID: <161519.rc813023169@nixpkgs.nixlore.dev>
In-Reply-To: <161519.rc812917779@nixpkgs.nixlore.dev>
References: <161519@nixpkgs.nixlore.dev> <161519.rc812917779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161519#discussion_r813023169
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/stacki3/default.nix b/pkgs/misc/stacki3/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +poetry2nix.mkPoetryApplication rec {
> +  pname = "stacki3";
> +  version = "1.0.0";
> +
> +  projectDir = fetchFromGitHub {
> +    owner = "ViliamV";
> +    repo = pname;
> +    rev = "8b835f7caed5f10b7cf18f4ee50d7b9695f548e8";

Sure, but I will have to introduce `python3Packages` for that.
