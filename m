From: "voidus" <voidus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watson: patch fixing shell completion
Date: Sun, 29 May 2022 20:15:02 +0000
Message-ID: <174315.rc884319269@nixpkgs.nixlore.dev>
In-Reply-To: <174315.rc881012417@nixpkgs.nixlore.dev>
References: <174315@nixpkgs.nixlore.dev> <174315.rc881012417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174315#discussion_r884319269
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

I'll integrate this suggestion once I fixed the actual completion, thank you for spelling it out, that helps a lot :)
