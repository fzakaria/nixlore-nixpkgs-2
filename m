From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim: use `openssl_1_1` to unbreak `nimble` and others
Date: Sun, 18 Sep 2022 21:36:22 +0000
Message-ID: <191479.c1250391330@nixpkgs.nixlore.dev>
In-Reply-To: <191479@nixpkgs.nixlore.dev>
References: <191479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191479#issuecomment-1250391330
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A better fix would be to patch Nim link to Openssl rather than use wishful runtime loading - https://github.com/nim-lang/Nim/blob/devel/lib/pure/dynlib.nim#L99
