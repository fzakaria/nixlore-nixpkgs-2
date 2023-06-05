From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Emacs refactor - Round II
Date: Mon, 05 Jun 2023 00:14:09 +0000
Message-ID: <235859.rc1217279995@nixpkgs.nixlore.dev>
In-Reply-To: <235859.rc1217095129@nixpkgs.nixlore.dev>
References: <235859@nixpkgs.nixlore.dev> <235859.rc1217095129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235859#discussion_r1217279995
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -1,7 +1,7 @@
> -{ pname ? "emacs"
> +{ pname
>  , version
>  , versionModifier ? ""
> -, name ? "emacs-${version}${versionModifier}"
> +, name ? "${pname}-${version}${versionModifier}"

Dunno. I have found no evidence of usage for it on Nixpkgs.
Do you believe it can be removed?
