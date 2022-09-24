From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: Add parentheses where description is ambiguous
Date: Sat, 24 Sep 2022 11:33:26 +0000
Message-ID: <191353.rc979229588@nixpkgs.nixlore.dev>
In-Reply-To: <191353.rc978983401@nixpkgs.nixlore.dev>
References: <191353@nixpkgs.nixlore.dev> <191353.rc978983401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191353#discussion_r979229588
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -216,19 +250,22 @@ rec {
>      };
>  
>      unspecified = mkOptionType {
> -      name = "unspecified";
> +      name = "unspecified value";
> +      descriptionClass = "noun";

Doesn't seem to lead to a problem, but here's the cleanup #192755
