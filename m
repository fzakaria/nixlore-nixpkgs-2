From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] php: Multiple package and extension updates
Date: Sat, 26 Jun 2021 07:00:17 +0000
Message-ID: <128087.rc659131002@nixpkgs.nixlore.dev>
In-Reply-To: <128087.rc658921293@nixpkgs.nixlore.dev>
References: <128087@nixpkgs.nixlore.dev> <128087.rc658921293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128087#discussion_r659131002
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/imagick/default.nix b/pkgs/development/php-packages/imagick/default.nix
> @@ -3,21 +3,8 @@
> [...]
>    pname = "imagick";
>  
> -  version = "3.4.4";
> -  sha256 = "0xvhaqny1v796ywx83w7jyjyd0nrxkxf34w9zi8qc8aw8qbammcd";
> -
> -  patches = [
> -    # Fix compatibility with PHP 8.
> -    (fetchpatch {

Removed
