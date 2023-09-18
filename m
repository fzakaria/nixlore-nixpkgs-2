From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jimtcl: Fix cross compilation and allow disable of SDL
Date: Mon, 18 Sep 2023 10:53:58 +0000
Message-ID: <253638.c1723173429@nixpkgs.nixlore.dev>
In-Reply-To: <253638@nixpkgs.nixlore.dev>
References: <253638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253638#issuecomment-1723173429
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the patch depends on https://github.com/msteveb/jimtcl/commit/d6ce55ad7e01a51acb8a2a909383366ecc89d0b2

We can try applying that too, or (probably better) we can just disable that test for now, as suggested by upstream.
