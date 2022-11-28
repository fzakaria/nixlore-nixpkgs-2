From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312: init at 3.12.0a2
Date: Mon, 28 Nov 2022 23:59:39 +0000
Message-ID: <203468.rc1034169780@nixpkgs.nixlore.dev>
In-Reply-To: <203468.rc1034145120@nixpkgs.nixlore.dev>
References: <203468@nixpkgs.nixlore.dev> <203468.rc1034145120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203468#discussion_r1034169780
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1108,8 +1108,6 @@ self: super: with self; {
>  
>    backports-shutil-which = callPackage ../development/python-modules/backports-shutil-which { };
>  
> -  backports_ssl_match_hostname = callPackage ../development/python-modules/backports_ssl_match_hostname { };

No, because there is no python version that could use it.
