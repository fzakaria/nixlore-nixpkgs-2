From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python_magic: pull upstream fix for file-5.41
Date: Sun, 24 Oct 2021 12:13:27 +0000
Message-ID: <142734.rc735109675@nixpkgs.nixlore.dev>
In-Reply-To: <142734.patch.483b98331b4e@nixpkgs.nixlore.dev>
References: <142734@nixpkgs.nixlore.dev> <142734.patch.483b98331b4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142734#discussion_r735109675
X-GitHub-Login: risicle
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

Giving patches a `name = ` is also a nice thing to do, e.g. `file-5.41-compat.patch`
