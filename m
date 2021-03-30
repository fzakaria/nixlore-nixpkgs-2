From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crypto-org-wallet: init at version 0.1.1
Date: Tue, 30 Mar 2021 15:14:01 +0000
Message-ID: <117497.c810344608@nixpkgs.nixlore.dev>
In-Reply-To: <117497@nixpkgs.nixlore.dev>
References: <117497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117497#issuecomment-810344608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 your changes seem to break the package:
> 
> ```
> error: anonymous function at /nix/store/ih14z41892v89vcza40js0djmdly41zc-nixos-20.09.3613.34f85de51bb/nixos/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix:3:1 called with unexpected argument 'nativeBuildInputs', at /nix/store/ih14z41892v89vcza40js0djmdly41zc-nixos-20.09.3613.34f85de51bb/nixos/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix:16:9
> (use '--show-trace' to show detailed location information)
> 
> There are 46 unread and relevant news items.
> Read them by running the command 'home-manager news'.
> ```

well, appimageTools.wrapType2 does not support cross compiling I guess.
