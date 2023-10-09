From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] treewide: make patch urls reproducible
Date: Mon, 09 Oct 2023 15:34:32 +0000
Message-ID: <258431.rc1350464886@nixpkgs.nixlore.dev>
In-Reply-To: <258431.rc1349879542@nixpkgs.nixlore.dev>
References: <258431@nixpkgs.nixlore.dev> <258431.rc1349879542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258431#discussion_r1350464886
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/udatetime/default.nix b/pkgs/development/python-modules/udatetime/default.nix
> @@ -15,8 +15,9 @@ buildPythonPackage rec {
>  
>    patches = [
>      # fix build with python 3.9
> +    # https://github.com/freach/udatetime/33
>      (fetchpatch {
> -      url = "https://github.com/freach/udatetime/pull/33.patch";
> +      url = "https://github.com/freach/udatetime/compare/75a07891426364f8bf0b44305b00bb1dd90534ae...2cfbc92cb274a80476a45c6c0d387c19e77a9f6e.patch";
>        sha256 = "02wm7ivkv1viqn2wflgd10dgpddfqfrwacmrldigb1mwb79n554j";

[this one](https://github.com/freach/udatetime/pull/33/commits/dbb04c9a427b61bc9df601492f426238550aa54f.patch) works, but i'll update the hash
