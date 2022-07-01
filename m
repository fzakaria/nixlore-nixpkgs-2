From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflare-warp: init
Date: Fri, 01 Jul 2022 15:49:59 +0000
Message-ID: <168092.c1172481218@nixpkgs.nixlore.dev>
In-Reply-To: <168092@nixpkgs.nixlore.dev>
References: <168092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168092#issuecomment-1172481218
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, I am super new to NixOS. Is there a way for me to use this package even without it getting merged? I really need it

The package is already on Nixpkgs (You will need to do some fixes as there is a missing package, `nftables`, that handles the tables). This PR, that contains the module, only simplifies the configuration of the package on the system. There is a way to do what you want, but I might not be the best person to help you on that unfortunately.
