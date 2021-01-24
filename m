From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Agda don't install Everything module
Date: Sun, 24 Jan 2021 12:09:20 +0000
Message-ID: <110512.rc563282697@nixpkgs.nixlore.dev>
In-Reply-To: <110512.rc563274788@nixpkgs.nixlore.dev>
References: <110512@nixpkgs.nixlore.dev> <110512.rc563274788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110512#discussion_r563282697
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/agda-packages.nix b/pkgs/top-level/agda-packages.nix
> @@ -1,17 +1,20 @@
>  { pkgs, lib, callPackage, newScope, Agda }:
>  
>  let
> +  agdaLib = import ../build-support/agda/lib.nix {

I like your suggestion. In fact I wanted to achieve this yesterday but I did not know how.
I think I do now, after learning more about Nix. Unfortunately I had to make the set `rec`ursive. Is this a problem?
TBH Recursive sets scare me a little.
