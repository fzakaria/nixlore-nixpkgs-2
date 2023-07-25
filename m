From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spdlog fails to build on nixos with latest unstable and master
Date: Tue, 25 Jul 2023 08:25:35 +0000
Message-ID: <245336.c1649360075@nixpkgs.nixlore.dev>
In-Reply-To: <245336@nixpkgs.nixlore.dev>
References: <245336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245336#issuecomment-1649360075
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's weird, CI was green when I merged #240730, and newly opened PRs still have a green CI - meaning that evaluation in `master` within nixpkgs is OK. Running with `--show-trace` implies that this has something to do with the `waybar` home-manager module. I'm keep investigating.
