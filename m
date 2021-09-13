From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Mon, 13 Sep 2021 09:23:31 +0000
Message-ID: <128749.c918004280@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-918004280
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got some more informations on the mystery.
Actually I'm running into the same problem that you have. However it doesn't happen straight away for me. My computer being quite slow, just after creating the derivation, I can cd into it. I can't do anything else though. If I try `nix path-info` it says the path is not valid.
looking into the store though (`ls /nix/store | rg node_modules`) there is a valid path being created. Could it be possible that the nix-daemon is moving the original path to a new one ?
I have the same nix version as you do.
The resulting nar file is quite big (30 M) and I can only get it from the correct path in the nix-store (found with `rg`).
[nar.tar.gz](https://github.com/NixOS/nixpkgs/files/7153103/nar.tar.gz)
