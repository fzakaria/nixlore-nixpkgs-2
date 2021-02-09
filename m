From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.blinkstick: 1.1.8 -> 1.2.0
Date: Tue, 09 Feb 2021 19:07:40 +0000
Message-ID: <112279.rc573157321@nixpkgs.nixlore.dev>
In-Reply-To: <112279.rc571638657@nixpkgs.nixlore.dev>
References: <112279@nixpkgs.nixlore.dev> <112279.rc571638657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112279#discussion_r573157321
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blinkstick/default.nix b/pkgs/development/python-modules/blinkstick/default.nix
> @@ -2,29 +2,29 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "3edf4b83a3fa1a7bd953b452b76542d54285ff6f1145b6e19f9b5438120fa408";
> +    sha256 = "0rdk3i81s6byw23za0bxvkh7sj5l16qxxgc2c53qjg3klc24wcm9";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Thanks for the hint. Removed.
