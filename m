From: "TECHNOFAB11" <TECHNOFAB11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: k0s
Date: Mon, 14 Aug 2023 14:39:58 +0000
Message-ID: <247158.c1677448932@nixpkgs.nixlore.dev>
In-Reply-To: <247158@nixpkgs.nixlore.dev>
References: <247158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247158#issuecomment-1677448932
X-GitHub-Login: TECHNOFAB11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually managed to at least build k0s: https://gitlab.com/TECHNOFAB/nix-packages/-/blob/main/pkgs/k0s/default.nix
It's not very nice because I had to give it `pkgs.kubernetes` and I'm not sure if thats optimal.
Wasn't able to get it working yet though, though downloading `k0s` and using that didn't work either, so I might have done something wrong. 
If anyone wants to test feel free to use my derivation (saying cuz there's no license in that repo)
