From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.argilla: init at 1.8.0
Date: Tue, 06 Jun 2023 11:24:23 +0000
Message-ID: <235951.rc1219454588@nixpkgs.nixlore.dev>
In-Reply-To: <235951.patch.dbce6a4505c7@nixpkgs.nixlore.dev>
References: <235951@nixpkgs.nixlore.dev> <235951.patch.dbce6a4505c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235951#discussion_r1219454588
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6457,6 +6459,8 @@ self: super: with self; {
>  
>    msgspec = callPackage ../development/python-modules/msgspec { };
>  
> +  msg-parser = callPackage ../development/python-modules/msg-parser { };
> +

Swap these two.
