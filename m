From: "a-h" <a-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Frequent `Killed: 9` with rust on M1 Mac
Date: Mon, 28 Mar 2022 16:24:32 +0000
Message-ID: <162795.c1080857392@nixpkgs.nixlore.dev>
In-Reply-To: <162795@nixpkgs.nixlore.dev>
References: <162795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162795#issuecomment-1080857392
X-GitHub-Login: a-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was on `nix (Nix) 2.3.16` (multi-user) but I decided to update to test with later versions.

I removed Nix from my Mac, and reinstalled which brought in `nix (Nix) 2.7.0` and also brought in a later version of rust (rustc 1.58.1) presumably due to updating channels, since once I started using it, I could run your example without first dropping the rust code in the toml file down to 2018.

However, still no problems for me. I tried it at least 10 times. I don't think it would make any difference about exactly which Mac I'm using, but I'm on an M1 Max MacBook Pro.

I probably don't use Nix in the way it seems to be designed - to create individual, minimal, reproducible dev environments. I'm usually the only person on a team that's using it, so I mostly use it to configure my system as a global level, and use a shell.nix from time-to-time. However, my entire config is here: https://github.com/a-h/dotfiles in case there's anything useful in there for you.

You don't have a virus scanner running do you? Killing a program randomly like that sounds like the sort of thing it might do.
