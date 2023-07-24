From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Syncthing "merge-syncthing-config" fails configuration updater preventing Syncthing service from running
Date: Mon, 24 Jul 2023 06:18:06 +0000
Message-ID: <245121.c1647281660@nixpkgs.nixlore.dev>
In-Reply-To: <245121@nixpkgs.nixlore.dev>
References: <245121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245121#issuecomment-1647281660
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aish... Indeed `nixosTest.syncthing-init` fails as well. I'm so sorry we didn't catch that in https://github.com/NixOS/nixpkgs/pull/233386 ... For sure https://github.com/NixOS/nixpkgs/pull/230196 should fix that. That mixed `jq` and Nix code is pretty hard to debug, so perhaps you'd be willing to test #230196 ? And with your approval it will get in faster? What do you think @Lassulus ?
