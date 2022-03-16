From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: file 'REPEAT' was not found in the Nix search path
Date: Wed, 16 Mar 2022 20:20:17 +0000
Message-ID: <163374.c1069585869@nixpkgs.nixlore.dev>
In-Reply-To: <163374@nixpkgs.nixlore.dev>
References: <163374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163374#issuecomment-1069585869
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bonds on `nixos` obviously all files under `nix/...` are read-only, so how to change the offending `<REPEAT>`?
(mind you, this occurred after trying to install from a local clone of `nixpkgs`, and nowhere in the source tree does this word occur).
