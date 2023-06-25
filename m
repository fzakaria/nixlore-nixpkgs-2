From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.micawber: 0.5.4 -> 0.5.5
Date: Sun, 25 Jun 2023 18:42:46 +0000
Message-ID: <239664.rc1241262198@nixpkgs.nixlore.dev>
In-Reply-To: <239664.patch.2bd7b1e147ac@nixpkgs.nixlore.dev>
References: <239664@nixpkgs.nixlore.dev> <239664.patch.2bd7b1e147ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239664#discussion_r1241262198
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/micawber/default.nix b/pkgs/development/python-modules/micawber/default.nix
> @@ -1,19 +1,29 @@
> [...]
> +  propagatedBuildInputs = [
> +    beautifulsoup4
> +  ];
>  
>    meta = with lib; {
>      homepage = "https://micawber.readthedocs.io/en/latest/";
> -    description = "A small library for extracting rich content from urls";
> +    description = "Module for extracting rich content from URLs";

@ryantm where does this description come from? the old is used in official places

https://pypi.org/project/micawber/
https://micawber.readthedocs.io/en/latest/
https://github.com/coleifer/micawber
