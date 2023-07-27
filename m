From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyd: 2.4.2 -> 2.4.3
Date: Thu, 27 Jul 2023 11:11:11 +0000
Message-ID: <245327.rc1276129940@nixpkgs.nixlore.dev>
In-Reply-To: <245327.patch.6591d332f934@nixpkgs.nixlore.dev>
References: <245327@nixpkgs.nixlore.dev> <245327.patch.6591d332f934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245327#discussion_r1276129940
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix

I've tested manually too and it seems useless now. Though you are probably more experienced with nix so make final decision, xd.
```diff
- # this is configurable in 2.4.2, later versions seem to remove this option.
- # post-2.4.2 may need to set makeFlags in the derivation:
- #
- #     makeFlags = [ "SOCKET_PATH/run/keyd/keyd.socket" ];
- environment.KEYD_SOCKET = "/run/keyd/keyd.sock";
-
```
Everything else is LGTM
