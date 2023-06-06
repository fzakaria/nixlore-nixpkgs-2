From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Emacs refactor - Round II
Date: Tue, 06 Jun 2023 11:00:16 +0000
Message-ID: <235859.rc1219423182@nixpkgs.nixlore.dev>
In-Reply-To: <235859.rc1217615884@nixpkgs.nixlore.dev>
References: <235859@nixpkgs.nixlore.dev> <235859.rc1217615884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235859#discussion_r1219423182
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -74,7 +72,7 @@
>  , WebKit
>  
>  # Boolean flags
> -, nativeComp ? true
> +, withNativeCompilation ? true

I am inclined to let it break.
Indeed I would like a "graceful break", something warning the user about this new option.
