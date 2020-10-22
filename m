From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib: Use Nix's static scope checking, fix error message, optimize
Date: Thu, 22 Oct 2020 10:56:38 +0000
Message-ID: <101139.rc510068703@nixpkgs.nixlore.dev>
In-Reply-To: <101139.patch.fe4a58eec078@nixpkgs.nixlore.dev>
References: <101139@nixpkgs.nixlore.dev> <101139.patch.fe4a58eec078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101139#discussion_r510068703
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -65,7 +65,7 @@ let
>        lessThan listToAttrs pathExists readFile replaceStrings seq
>        stringLength sub substring tail;
>      inherit (self.trivial) id const pipe concat or and bitAnd bitOr bitXor
> -      bitNot boolToString mergeAttrs flip mapNullable inNixShell min max
> +      bitNot boolToString mergeAttrs flip mapNullable inNixShell isFloat min max

how was it exposed before?
