From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use lib.getExe more
Date: Sat, 23 Sep 2023 19:28:13 +0000
Message-ID: <255055.c1732393089@nixpkgs.nixlore.dev>
In-Reply-To: <255055@nixpkgs.nixlore.dev>
References: <255055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255055#issuecomment-1732393089
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

trying to track down the incorrect `lib.getExe` it doesn't seem to be an issue on x86_64-linux
Result of `nixpkgs-review pr 255055` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

  6 packages built:

- apache-jena-fuseki
- dxvk
- dxvk.bin
- dxvk.lib
- dxvk_2
- sabnzbd
