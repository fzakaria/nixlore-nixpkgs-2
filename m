From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multitail: 6.5.0 -> 6.5.2
Date: Sat, 17 Sep 2022 07:36:15 +0000
Message-ID: <190755.c1250021437@nixpkgs.nixlore.dev>
In-Reply-To: <190755@nixpkgs.nixlore.dev>
References: <190755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190755#issuecomment-1250021437
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be our issue, See https://github.com/NixOS/nixpkgs/blob/cb28e87cd7e833f38ab431dbebf1d8ed00d952ee/doc/stdenv/stdenv.chapter.md#format-format . I find two solutions (well, other than not to use the repo I am suggesting XD), one https://github.com/NixOS/nixpkgs/blob/350fd0044447ae8712392c6b212a18bdf2433e71/pkgs/development/tools/shadered/default.nix#L41 and the other https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/applications/audio/gxmatcheq-lv2/default.nix#L20
