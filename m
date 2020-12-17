From: "YuMingLiao" <YuMingLiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: attribute 'happy_1_19_5' missing
Date: Thu, 17 Dec 2020 20:17:40 +0000
Message-ID: <106660.c747677981@nixpkgs.nixlore.dev>
In-Reply-To: <106660@nixpkgs.nixlore.dev>
References: <106660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106660#issuecomment-747677981
X-GitHub-Login: YuMingLiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found the working one is ghcjs86. 
I can use it by `nix-shell -p haskell.packages.ghcjs86.ghcWithPackages (pkgs: with pkgs; [ ... ])`.
