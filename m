From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add attrsets.mainProgram
Date: Thu, 23 Dec 2021 17:13:59 +0000
Message-ID: <138418.rc774695328@nixpkgs.nixlore.dev>
In-Reply-To: <138418.rc774693811@nixpkgs.nixlore.dev>
References: <138418@nixpkgs.nixlore.dev> <138418.rc774693811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138418#discussion_r774695328
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -496,6 +496,10 @@ rec {
>    getDev = getOutput "dev";
>    getMan = getOutput "man";
>  
> +  /* Get the path to a package's main executable */
> +  mainProgram = pkg:

Please let's keep `bin` as the directory. The executable files can be `exe` if we want to keep it short.
