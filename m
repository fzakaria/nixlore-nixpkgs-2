From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm11-ce: add support for aarch64-linux
Date: Sat, 16 Oct 2021 01:24:06 +0000
Message-ID: <141825.c944833449@nixpkgs.nixlore.dev>
In-Reply-To: <141825@nixpkgs.nixlore.dev>
References: <141825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141825#issuecomment-944833449
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this through emulation via QEMU: https://nixos.wiki/wiki/NixOS_on_ARM#Compiling_through_QEMU

TruffleRuby seems broken at the moment, but I will leave it to someone in the future if they want to fix it. It is also broken or darwin so it shouldn't be too much of issue.
