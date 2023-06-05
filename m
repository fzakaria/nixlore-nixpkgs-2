From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Emacs refactor - Round II
Date: Mon, 05 Jun 2023 01:48:56 +0000
Message-ID: <235859.rc1217339839@nixpkgs.nixlore.dev>
In-Reply-To: <235859.patch.e5e43e6beb41@nixpkgs.nixlore.dev>
References: <235859@nixpkgs.nixlore.dev> <235859.patch.e5e43e6beb41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235859#discussion_r1217339839
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -74,7 +74,7 @@
>  , WebKit
>  
>  # Boolean flags
> -, nativeComp ? true

If you insist on this rename, you may as well call it `withNativeCompilation` since
a) many of our other boolean flags are prefixed with `with` and 
b) the configuration flag is `--with-native-compilation`.
