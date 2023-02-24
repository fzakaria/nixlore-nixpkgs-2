From: "JamesReynolds" <JamesReynolds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packaging request: AudioRelay
Date: Fri, 24 Feb 2023 09:41:18 +0000
Message-ID: <189814.c1443359833@nixpkgs.nixlore.dev>
In-Reply-To: <189814@nixpkgs.nixlore.dev>
References: <189814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189814#issuecomment-1443359833
X-GitHub-Login: JamesReynolds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've created a flake that works: https://github.com/JamesReynolds/audiorelay-flake.

`nix run github:JamesReynolds/audiorelay-flake --impure`

This requires the three UDP ports: 59100, 59200, 59716 and is x86_64-linux only.

Only tested on nixos-22.11. I'll look at further integration when time allows. ...given that my previous comment was ~4 months ago this may take some time!
