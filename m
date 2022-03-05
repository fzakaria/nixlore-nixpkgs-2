From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systemd: 249 -> 250
Date: Sat, 05 Mar 2022 20:35:05 +0000
Message-ID: <156096.c1059827735@nixpkgs.nixlore.dev>
In-Reply-To: <156096@nixpkgs.nixlore.dev>
References: <156096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156096#issuecomment-1059827735
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this onto latest staging, fixed the conflicts, and dropped `-Defi-ld=gold` as suggested in https://github.com/NixOS/nixpkgs/pull/156096#discussion_r820131894.

Considering this has been open for quite some time, and tested by some people already, I'll run the `nixosTests.systemd{-boot}` tests once more, and then we should merge this.
