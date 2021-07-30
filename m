From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: make config path configurable
Date: Fri, 30 Jul 2021 23:03:07 +0000
Message-ID: <131356.c890238975@nixpkgs.nixlore.dev>
In-Reply-To: <131356@nixpkgs.nixlore.dev>
References: <131356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131356#issuecomment-890238975
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rhoriguchi there are a number of ways you can take care of this. Copy the config file in the `preStart` script, `tmpfiles`, etc... this is fine for you to do because you understand and know what you're doing.
> 
> We wouldn't want to give less experienced users the false impression that NixOS manages configuration, so we _probably_ shouldn't add an option.

I just thinkt it would be nice to have en option for less experience user, but I have no issue extending the module in my config.
