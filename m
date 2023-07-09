From: "ruby0b" <ruby0b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyload-ng: init at 0.5.0b3.dev72
Date: Sun, 09 Jul 2023 11:09:52 +0000
Message-ID: <242260.rc1257461787@nixpkgs.nixlore.dev>
In-Reply-To: <242260.rc1257383718@nixpkgs.nixlore.dev>
References: <242260@nixpkgs.nixlore.dev> <242260.rc1257383718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242260#discussion_r1257461787
X-GitHub-Login: ruby0b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1419,7 +1419,7 @@ mapAliases ({
>    pybitmessage = throw "pybitmessage was removed from nixpkgs as it is stuck on python2"; # Added 2022-01-01
>    pyext = throw "pyext was removed because it does not support python 3.11, is upstream unmaintained and was unused"; # Added 2022-11-21
>    pygmentex = texlive.bin.pygmentex; # Added 2019-12-15
> -  pyload = throw "pyload has been removed from nixpkgs, as it was unmaintained"; # Added 2021-03-21
> +  pyload = throw "pyload has been removed from nixpkgs. Use pyload-ng instead."; # Added 2021-03-21

Previously I got told that the old date should be kept :') https://github.com/NixOS/nixpkgs/pull/233100#discussion_r1206701931

I've now changed it to "Added 2021-03-21; Edited 2023-07-09"
