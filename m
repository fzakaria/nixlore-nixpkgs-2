From: "voidus" <voidus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watson: patch fixing shell completion
Date: Mon, 06 Jun 2022 14:00:13 +0000
Message-ID: <174315.rc890179262@nixpkgs.nixlore.dev>
In-Reply-To: <174315.rc890154281@nixpkgs.nixlore.dev>
References: <174315@nixpkgs.nixlore.dev> <174315.rc890154281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174315#discussion_r890179262
X-GitHub-Login: voidus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/watson/default.nix b/pkgs/applications/office/watson/default.nix
> @@ -13,6 +13,15 @@ buildPythonApplication rec {
>      sha256 = "sha256-/AASYeMkt18KPJljAjNPRYOpg/T5xuM10LJq4LrFD0g=";
>    };
>  
> +  patches = [
> +    # https://github.com/TailorDev/Watson/pull/473
> +    (pkgs.fetchpatch {

No need to attack me personally -.-
