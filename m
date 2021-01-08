From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium build fails, No space left on device
Date: Fri, 08 Jan 2021 19:58:42 +0000
Message-ID: <100281.c756964187@nixpkgs.nixlore.dev>
In-Reply-To: <100281@nixpkgs.nixlore.dev>
References: <100281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100281#issuecomment-756964187
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into the same thing (nixos-unstable @ 2f47650c2f28d87f86ab807b8a339c684d91ec56) while trying to run `nixpkgs-review` on https://github.com/NixOS/nixpkgs/pull/108688. I had to `doas mount -o remount,size=50% /tmp` in order for the build to proceed.
