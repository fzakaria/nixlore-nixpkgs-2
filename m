From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312: init at 3.12.0a2
Date: Mon, 28 Nov 2022 23:59:53 +0000
Message-ID: <203468.rc1034169912@nixpkgs.nixlore.dev>
In-Reply-To: <203468.rc1034143536@nixpkgs.nixlore.dev>
References: <203468@nixpkgs.nixlore.dev> <203468.rc1034143536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203468#discussion_r1034169912
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2832,8 +2832,6 @@ self: super: with self; {
>  
>    EasyProcess = callPackage ../development/python-modules/easyprocess { };
>  
> -  easysnmp = callPackage ../development/python-modules/easysnmp { };
> -

Was only supported up to python 3.6 which was removed long ago.
