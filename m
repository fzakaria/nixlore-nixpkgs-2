From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add 'cookbook', a simple recipe hoster
Date: Sun, 08 Jan 2023 18:32:11 +0000
Message-ID: <209725.rc1064184677@nixpkgs.nixlore.dev>
In-Reply-To: <209725.patch.de4f4f711c6d@nixpkgs.nixlore.dev>
References: <209725@nixpkgs.nixlore.dev> <209725.patch.de4f4f711c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209725#discussion_r1064184677
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1979,6 +1979,8 @@ self: super: with self; {
>  
>    convertdate = callPackage ../development/python-modules/convertdate { };
>  
> +  cookbook = callPackage ../servers/cookbook { };

Is this a mere Python lib, or it also runs from command line?
