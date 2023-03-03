From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: 12.9.0 -> 12.16.0
Date: Fri, 03 Mar 2023 15:36:26 +0000
Message-ID: <197848.c1453711434@nixpkgs.nixlore.dev>
In-Reply-To: <197848@nixpkgs.nixlore.dev>
References: <197848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197848#issuecomment-1453711434
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be working fine for me.
The failing test is apparently a timeout. Maybe we can retry it, or maybe there's something preventing it from running in the nix build environment and needs patching out?
cc @thorstenweber83 @mmahut @Craftzman7 ?
