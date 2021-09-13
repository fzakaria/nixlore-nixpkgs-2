From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.binwalk: 2.3.2 -> 27
Date: Mon, 13 Sep 2021 12:58:51 +0000
Message-ID: <137599.rc707309342@nixpkgs.nixlore.dev>
In-Reply-To: <137599.rc707033857@nixpkgs.nixlore.dev>
References: <137599@nixpkgs.nixlore.dev> <137599.rc707033857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137599#discussion_r707309342
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/binwalk/default.nix b/pkgs/development/python-modules/binwalk/default.nix
> @@ -22,13 +22,13 @@
>  
>  buildPythonPackage rec {
>    pname = "binwalk";
> -  version = "2.3.2";
> +  version = "27";

Converted this to draft. It looks like something is wrong with the default updateScript, @FRidh @jonringer .

I get the same changes if I run:

```
nix-shell maintainers/scripts/update.nix --argstr path python38Packages.binwalk
```
