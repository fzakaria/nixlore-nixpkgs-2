From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] treewide: some desktop file cleanups
Date: Tue, 22 Feb 2022 16:59:12 +0000
Message-ID: <161374.c1048010173@nixpkgs.nixlore.dev>
In-Reply-To: <161374@nixpkgs.nixlore.dev>
References: <161374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161374#issuecomment-1048010173
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://user-images.githubusercontent.com/386765/155180930-69f43a53-2b7d-437b-8585-5b9633f02050.png)

So, more changes. `makeDesktopItem` now supports every argument defined in the spec, declaratively, using the right data types where appropriate, and also actions.

https://github.com/NixOS/nixpkgs/pull/161374/commits/f46aa0e16871f324edcda4dbd04f49a9a6b73de1 refactors the builder itself, https://github.com/NixOS/nixpkgs/pull/161374/commits/bf21be532f76cd0118e3017a68e2e6ba1683b727 is a semi-automated batch change to all the call sites (I've looked over it manually and made sure it evaluates, but didn't rebuild everything because that would take ages), and finally https://github.com/NixOS/nixpkgs/pull/161374/commits/f1a05e8aadcdc2f1cb2052b2ecaf7547333f100c is the commit that started it all.
