From: "voidus" <voidus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watson: patch fixing shell completion
Date: Tue, 24 May 2022 23:14:51 +0000
Message-ID: <174315.rc881051715@nixpkgs.nixlore.dev>
In-Reply-To: <174315.rc881012417@nixpkgs.nixlore.dev>
References: <174315@nixpkgs.nixlore.dev> <174315.rc881012417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174315#discussion_r881051715
X-GitHub-Login: voidus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/watson/default.nix b/pkgs/applications/office/watson/default.nix
> @@ -13,6 +13,10 @@ buildPythonApplication rec {
>      sha256 = "sha256-/AASYeMkt18KPJljAjNPRYOpg/T5xuM10LJq4LrFD0g=";
>    };
>  
> +  patches = [
> +    ./fix-completions.patch # https://github.com/TailorDev/Watson/pull/473

I'm not sure what that is, but I will investigate.

In related news, turns out there's some other issues with completion since they updated the click dependency, so I'll mark this WIP until I can look into it.
