From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Sat, 31 Dec 2022 03:15:51 +0000
Message-ID: <127902.c1368155862@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1368155862
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu good call, that gets me a working nuclear derivation again. Unfortunately, no amount of modifying the shared libraries seems to affect the central issue. It looks like macvim takes the nuclear option. Should we just figure out handling that for emacsMacport?
