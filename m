From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Tue, 25 Jul 2023 12:43:32 +0000
Message-ID: <241717.rc1273478325@nixpkgs.nixlore.dev>
In-Reply-To: <241717.rc1273291597@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev> <241717.rc1273291597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1273478325
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/development/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/development/lomiri-ui-toolkit/default.nix
> @@ -0,0 +1,312 @@
> [...]
> +    gdb
> +    xvfb-run
> +  ];
> +
> +  dontWrapQtApps = true;
> +
> +  qmakeFlags = [
> +    # docs require Qt's qdoc, which we don't have(?)

#245379 for the change to `libsForQt5.qttools` against staging. Docs aren't urgent for this so it's not a blocker for me, but I do have a docs-enabling commit ready once that's merged.
