From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Sun, 13 Dec 2020 04:31:54 +0000
Message-ID: <89775.c743947756@nixpkgs.nixlore.dev>
In-Reply-To: <89775@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#issuecomment-743947756
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I was able to reproduce this. However, it fails on the SDK tools instead of build-tools for me, because the build-tools are binary cached for me locally. With a set -x on tools/26.nix, it seems to die in autoPatchelf for some reason. Was there recently a change to autoPatchelf?
