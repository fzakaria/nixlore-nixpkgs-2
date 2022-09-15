From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin broken on nixos-unstable
Date: Thu, 15 Sep 2022 14:15:49 +0000
Message-ID: <191063.c1248164306@nixpkgs.nixlore.dev>
In-Reply-To: <191063@nixpkgs.nixlore.dev>
References: <191063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191063#issuecomment-1248164306
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do you call `nix-shell`? Maybe the current user has an outdated `nixpkgs` channel that takes precedence over the system one? (check the output of `nix-channel --list`)
