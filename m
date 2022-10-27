From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eduke32: 20210910 -> 20221026
Date: Thu, 27 Oct 2022 06:48:52 +0000
Message-ID: <197798.c1293070857@nixpkgs.nixlore.dev>
In-Reply-To: <197798@nixpkgs.nixlore.dev>
References: <197798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197798#issuecomment-1293070857
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it's because `eduke32` is already broken on `master`. bisect says it was broken by  commit 0bea4a194f7103fcedc0226a74e50657875a7c4d `cc-wrapper/setup-hook.sh: remove duplicate flags in NIX_CFLAGS_COMPILE`.
