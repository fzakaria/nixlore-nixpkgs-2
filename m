From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libva1-minimal on unstable
Date: Fri, 10 Feb 2023 23:57:15 +0000
Message-ID: <215664.c1426506435@nixpkgs.nixlore.dev>
In-Reply-To: <215664@nixpkgs.nixlore.dev>
References: <215664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215664#issuecomment-1426506435
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According nixpkgs shows steam pulls `pkgsi686Linux.libva`, but the versions don't match, I will grant you that it's probably nixos-enter being shit at seting up the right environment for builds (since I'm having issues booting the system), but I still don't understand why it's not just pulling from the cache unless it 1: never builds it, or 2: fails to build and the cache is a problem.

it's just `programs.steam.enable = true` in my nixos config, and it's only just recently stopped working, atleast for this system.
