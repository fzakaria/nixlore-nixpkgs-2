From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper/setup-hook.sh: remove duplicate flags in NIX_CFLAGS_COMPILE
Date: Thu, 27 Oct 2022 06:50:22 +0000
Message-ID: <191724.c1293072127@nixpkgs.nixlore.dev>
In-Reply-To: <191724@nixpkgs.nixlore.dev>
References: <191724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191724#issuecomment-1293072127
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0bea4a194f7103fcedc0226a74e50657875a7c4d `cc-wrapper/setup-hook.sh: remove duplicate flags in NIX_CFLAGS_COMPILE` also broke eduke32:
https://github.com/NixOS/nixpkgs/pull/197798#issuecomment-1291196023
