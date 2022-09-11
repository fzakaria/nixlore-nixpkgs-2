From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: convert patchPhase to postPatch
Date: Sun, 11 Sep 2022 15:32:55 +0000
Message-ID: <190790.rc967847459@nixpkgs.nixlore.dev>
In-Reply-To: <190790@nixpkgs.nixlore.dev>
References: <190790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190790#discussion_r967847459
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -65,7 +65,7 @@ in
>  , broken ? false
>  , preCompileBuildDriver ? null, postCompileBuildDriver ? null
>  , preUnpack ? null, postUnpack ? null
> -, patches ? null, patchPhase ? null, prePatch ? "", postPatch ? ""
> +, patches ? null, postPatch ? null, prePatch ? "", postPatch ? ""

What are you trying to do here?  This doesn't make sense and will likely not evaluate.
