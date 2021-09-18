From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add attrsets.mainProgram
Date: Sat, 18 Sep 2021 18:36:38 +0000
Message-ID: <138418.rc711625324@nixpkgs.nixlore.dev>
In-Reply-To: <138418.rc711621457@nixpkgs.nixlore.dev>
References: <138418@nixpkgs.nixlore.dev> <138418.rc711621457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138418#discussion_r711625324
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -496,6 +496,10 @@ rec {
>    getDev = getOutput "dev";
>    getMan = getOutput "man";
>  
> +  /* Get a package's main executable's path */

@samuelgrf The suggested change seems like unidiomatic English to me, but I just pushed an alternative formulation without nested `'s`.  Can you confirm this solves the issue you saw, or clarify what was the issue?
