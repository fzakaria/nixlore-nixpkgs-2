From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ida-free: init at 8.1.0.221006
Date: Mon, 13 Feb 2023 09:41:27 +0000
Message-ID: <201544.c1427628534@nixpkgs.nixlore.dev>
In-Reply-To: <201544@nixpkgs.nixlore.dev>
References: <201544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201544#issuecomment-1427628534
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hmm. we can still create an `ida-free-installer` which will download ida-free on runtime

This is better addressed at build time with `requireFile` (e.g. https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/oraclejdk/jdk11-linux.nix#L14)

I have had a personal derivation for IDA free 8.2 for a while. Should I PR it or put it on NUR? https://github.com/lourkeur/distro/blob/main/pkgs/packages/ida-free.nix
