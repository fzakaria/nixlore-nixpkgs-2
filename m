From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_18: fix pkgsCross.raspberryPi.pkgsBuildHost.go_1_18
Date: Wed, 13 Jul 2022 20:24:32 +0000
Message-ID: <174612.c1183642880@nixpkgs.nixlore.dev>
In-Reply-To: <174612@nixpkgs.nixlore.dev>
References: <174612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174612#issuecomment-1183642880
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue on nixos-22.05. The problem was introduced by adding "depsBuildTarget = lib.optional isCross targetCC;" in #173491
