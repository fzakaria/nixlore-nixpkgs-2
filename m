From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper hardeningFlags tests: fix expected behaviour in corner cases, add tests for `stackclashprotection`
Date: Sun, 28 Jul 2024 17:58:09 +0000
Message-ID: <253186.c2254595778@nixpkgs.nixlore.dev>
In-Reply-To: <253186@nixpkgs.nixlore.dev>
References: <253186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253186#issuecomment-2254595778
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume this is `pkgs.tests.hardeningFlags-clang.pieExplicitDisabled` failing, which fails for me too. I just haven't marked it as `broken` because ... I'm not really happy with it being broken ;)

Is it that it's not possible to disable pie on clang/linux? Are we just not supplying the right flags at the right point? Don't know - it's something we need to investigate at some point.
