From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bump luarocks packages
Date: Sun, 22 Oct 2023 10:40:07 +0000
Message-ID: <258819.c1774058597@nixpkgs.nixlore.dev>
In-Reply-To: <258819@nixpkgs.nixlore.dev>
References: <258819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258819#issuecomment-1774058597
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the thoughtful review, as a follow up I've:
- marked openrussian-cli as broken
- updated nelua
- tried to fix std._normalize but the build failed even then,  we were using an unstable version that is broken so instead I told it to use the stable version and opened https://github.com/nix-community/luarocks-nix/pull/32 to prepare for the next release. I've packaged ldoc anyway
- lua*Packages.lua-resty-openidc can be adjusted easily once this reaches master for ZHF, but I wanted to have this PR in staging before 23.11 release.
