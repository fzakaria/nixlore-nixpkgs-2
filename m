From: "YuMingLiao" <YuMingLiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: attribute 'happy_1_19_5' missing
Date: Sat, 12 Dec 2020 02:04:20 +0000
Message-ID: <106660.c743643964@nixpkgs.nixlore.dev>
In-Reply-To: <106660@nixpkgs.nixlore.dev>
References: <106660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106660#issuecomment-743643964
X-GitHub-Login: YuMingLiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After removing the version restrictions in `nixpkgs/pkgs/development/compilers/ghcjs-ng/8.6/dep-overrides.nix` (`happy=self.happy;` `shelly=super.shelly;`) in my local repository, 
`nix-env -f $NIXPKGS -iA haskell.compiler.ghcjs` starts to compile ghcjs normally (seemly in one sleep).
