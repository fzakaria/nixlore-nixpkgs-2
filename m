From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib: Use Nix's static scope checking, fix error message, optimize
Date: Thu, 22 Oct 2020 10:57:59 +0000
Message-ID: <101139.rc510069425@nixpkgs.nixlore.dev>
In-Reply-To: <101139.patch.fe4a58eec078@nixpkgs.nixlore.dev>
References: <101139@nixpkgs.nixlore.dev> <101139.patch.fe4a58eec078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101139#discussion_r510069425
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -63,7 +63,7 @@ let
>        deepSeq elem elemAt filter genericClosure genList getAttr
>        hasAttr head isAttrs isBool isInt isList isString length
>        lessThan listToAttrs pathExists readFile replaceStrings seq
> -      stringLength sub substring tail;
> +      stringLength sub substring tail trace;

This has been bothering me for a while :+1:
