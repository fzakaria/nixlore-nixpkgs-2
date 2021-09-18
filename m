From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add attrsets.mainProgram
Date: Sat, 18 Sep 2021 18:00:02 +0000
Message-ID: <138418.rc711621457@nixpkgs.nixlore.dev>
In-Reply-To: <138418.patch.49eb934f7ced@nixpkgs.nixlore.dev>
References: <138418@nixpkgs.nixlore.dev> <138418.patch.49eb934f7ced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138418#discussion_r711621457
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -496,6 +496,10 @@ rec {
>    getDev = getOutput "dev";
>    getMan = getOutput "man";
>  
> +  /* Get a package's main executable's path */

```suggestion
  /* Get path to main executable of a package */
```
