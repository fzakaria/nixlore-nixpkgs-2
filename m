From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] php: Multiple package and extension updates
Date: Fri, 25 Jun 2021 17:18:30 +0000
Message-ID: <128087.rc658921293@nixpkgs.nixlore.dev>
In-Reply-To: <128087.patch.cb50ba70d7ac@nixpkgs.nixlore.dev>
References: <128087@nixpkgs.nixlore.dev> <128087.patch.cb50ba70d7ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128087#discussion_r658921293
X-GitHub-Login: SuperSandro2000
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

Please remove the unused fetchpatch from inputs.
