From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: init at 17.4.3
Date: Sun, 26 Dec 2021 18:38:08 +0000
Message-ID: <152113.rc775273305@nixpkgs.nixlore.dev>
In-Reply-To: <152113.rc775171801@nixpkgs.nixlore.dev>
References: <152113@nixpkgs.nixlore.dev> <152113.rc775171801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152113#discussion_r775273305
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
> @@ -0,0 +1,169 @@
> [...]
> +, glib
> +, libarchive
> +}:
> +let
> +  davinci = (
> +    stdenv.mkDerivation rec {
> +      pname = "davinci-resolve";
> +      version = "17.4.1";

Thanks. Updated!
