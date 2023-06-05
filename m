From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Emacs refactor - Round II
Date: Mon, 05 Jun 2023 01:45:44 +0000
Message-ID: <235859.rc1217337384@nixpkgs.nixlore.dev>
In-Reply-To: <235859.rc1217095129@nixpkgs.nixlore.dev>
References: <235859@nixpkgs.nixlore.dev> <235859.rc1217095129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235859#discussion_r1217337384
X-GitHub-Login: leungbk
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

We don't use this in the emacs-overlay, if it helps.
