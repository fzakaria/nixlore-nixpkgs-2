From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] waf: fix cross-compilation
Date: Tue, 05 Sep 2023 01:22:32 +0000
Message-ID: <252874.c1705818663@nixpkgs.nixlore.dev>
In-Reply-To: <252874@nixpkgs.nixlore.dev>
References: <252874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252874#issuecomment-1705818663
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`jack2` pulls in a bunch of dependencies that are broken for other reasons, `libjack2` is the minimal version that should work

@ofborg build pkgsCross.armv7l-hf-multiplatform.libjack2
