From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python_magic: pull upstream fix for file-5.41
Date: Sun, 24 Oct 2021 12:20:04 +0000
Message-ID: <142734.rc735110469@nixpkgs.nixlore.dev>
In-Reply-To: <142734.rc735109675@nixpkgs.nixlore.dev>
References: <142734@nixpkgs.nixlore.dev> <142734.rc735109675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142734#discussion_r735110469
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-magic/default.nix b/pkgs/development/python-modules/python-magic/default.nix
> @@ -20,6 +21,12 @@ buildPythonPackage rec {
>    };
>  
>    patches = [
> +    # pull upstream patch to support file-5.41
> +    (fetchpatch {

Good idea! Added `name = "file-5.41-compat.patch";`.
