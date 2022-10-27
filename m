From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-font: 2017-03-30 -> 2.010
Date: Thu, 27 Oct 2022 15:57:38 +0000
Message-ID: <196705.rc1007086934@nixpkgs.nixlore.dev>
In-Reply-To: <196705.rc1006703655@nixpkgs.nixlore.dev>
References: <196705@nixpkgs.nixlore.dev> <196705.rc1006703655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196705#discussion_r1007086934
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/go-font/default.nix b/pkgs/data/fonts/go-font/default.nix
> @@ -1,11 +1,11 @@
>  { lib, fetchgit }:
>  
>  let
> -  version = "2017-03-30";
> +  version = "2022-06-17";

I spent quite a bit of time on deciding what this should be :)
I first changed it to `2.010` as it was declared in the commit. ...But then it felt odd to declare a version where the upstream doesn't use any VCS tags. Considered maybe it should be `2.010-2022-06-17` but it was long for no good reason. Sighed and fell back to datestamp.

If you as the maintainer are OK with `2.010` directly to a commit hash, I'll happily update the PR.
