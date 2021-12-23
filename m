From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add attrsets.mainProgram
Date: Thu, 23 Dec 2021 17:10:46 +0000
Message-ID: <138418.rc774693811@nixpkgs.nixlore.dev>
In-Reply-To: <138418.patch.49eb934f7ced@nixpkgs.nixlore.dev>
References: <138418@nixpkgs.nixlore.dev> <138418.patch.49eb934f7ced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138418#discussion_r774693811
X-GitHub-Login: zimbatm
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

What do you think `mainBin` to make it a bit shorter? I know it's bike-shedding territory, feel free to ignore.
