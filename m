From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xivauncher
Date: Tue, 02 May 2023 19:38:13 +0000
Message-ID: <229476.c1532043190@nixpkgs.nixlore.dev>
In-Reply-To: <229476@nixpkgs.nixlore.dev>
References: <229476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229476#issuecomment-1532043190
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm bisecting this; b04b334 (current `master` or so) is bad, da45bf6 (my current `nixos-version --hash`) is good, currently building cc5ea7e, but it's going to take a very long time. (if you have a tighter bound, like "what was your nixpkgs revision before it broke", that would be extremely useful!)

e3652e0735fbec227f342712f180f4f21f0594f2 appears good for me, which is unnerving... could you checkout that commit and try `nix-build -A xivlauncher` and see if it works? and also check b04b334?
