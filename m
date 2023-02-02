From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bcachefs patches no longer apply on linuxPackages_latest (6.1.6+)
Date: Thu, 02 Feb 2023 18:25:40 +0000
Message-ID: <212086.c1414179573@nixpkgs.nixlore.dev>
In-Reply-To: <212086@nixpkgs.nixlore.dev>
References: <212086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212086#issuecomment-1414179573
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it might cause troubles with the nixos module and I would like to keep the nixos module

There is no way to workaround this? Maybe override package to not broken?

I ask because `bcachefs` lists on many builds in nixpkgs-review. It is always popping up. Just happened now again:
![image](https://user-images.githubusercontent.com/5861043/216414460-2d57cb74-7c28-4ce0-a105-efea020c270c.png)
