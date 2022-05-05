From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: chown user:group instead of user.group to fix warnings from coreutils 9.1
Date: Thu, 05 May 2022 16:17:10 +0000
Message-ID: <171554.c1118760736@nixpkgs.nixlore.dev>
In-Reply-To: <171554@nixpkgs.nixlore.dev>
References: <171554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171554#issuecomment-1118760736
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you do the same thing to these files please?

nixos/modules/services/networking/pptpd.nix
line 111

nixos/modules/services/networking/prayer.nix
line 85

nixos/modules/services/networking/tinc.nix
line 386 and 388

nixos/modules/services/networking/gateone.nix
line 39 and 43

nixos/modules/services/networking/xl2tpd.nix
lines 119,124,130

nixos/modules/services/web-apps/restya-board.nix
lines 297,305,306,307

nixos/modules/services/continuous-integration/hydra/default.nix
lines 303,309,313,341

nixos/tests/virtualbox.nix
line 225
