From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watson: patch fixing shell completion
Date: Wed, 08 Jun 2022 18:23:46 +0000
Message-ID: <174315.rc892722954@nixpkgs.nixlore.dev>
In-Reply-To: <174315.rc890154281@nixpkgs.nixlore.dev>
References: <174315@nixpkgs.nixlore.dev> <174315.rc890154281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174315#discussion_r892722954
X-GitHub-Login: oxzi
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

Perhaps it would be more useful to link the proper section of the documentation instead of using harsh words.

@voidus: Would you please try adding `fetchpatch` next to `fetchFromGitHub` in the header?
