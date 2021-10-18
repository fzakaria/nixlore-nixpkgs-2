From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases: cleanup
Date: Mon, 18 Oct 2021 21:02:10 +0000
Message-ID: <142133.rc731313970@nixpkgs.nixlore.dev>
In-Reply-To: <142133.rc731302461@nixpkgs.nixlore.dev>
References: <142133@nixpkgs.nixlore.dev> <142133.rc731302461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142133#discussion_r731313970
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1092,11 +1068,6 @@ mapAliases ({
> [...]
>    dina-font-pcf = dina-font; # added 2020-02-09
>  
> -  # added 2019-04-13
> -  # *-polly pointed to llvmPackages_latest
> -  llvm-polly = throw "llvm-polly: clang is now built with polly-plugin by default";
> -  clang-polly = throw "clang-polly: clang is now built with polly-plugin by default";
> -
>    /* Cleanup before 20.09 */

> Before 20.09 is long over. Can be removed.

that's what we were thinking, there's two blocks of `remove before <release that has already happened>` and one for 21.11 that we could see
