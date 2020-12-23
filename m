From: "YuMingLiao" <YuMingLiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: attribute 'happy_1_19_5' missing
Date: Wed, 23 Dec 2020 12:21:14 +0000
Message-ID: <106660.c750250903@nixpkgs.nixlore.dev>
In-Reply-To: <106660@nixpkgs.nixlore.dev>
References: <106660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106660#issuecomment-750250903
X-GitHub-Login: YuMingLiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout, thanks. Good to know.

I don't know how to make ghcjs to adopt the latest happy.

I use a workaround. I assigned the happy_1_19_5 and shelly_1_8_1 variables to its relative nix files in .config/nixpkgs/config.nix. And now haskell.packages.ghcjs and haskell.packages.ghcjs86 both works.

And I can directly use ghcjs without ghcjs-examples.
So I guess I can close this issue now.
