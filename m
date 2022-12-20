From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dumb-init: fix musl
Date: Tue, 20 Dec 2022 11:19:29 +0000
Message-ID: <206434.c1359206046@nixpkgs.nixlore.dev>
In-Reply-To: <206434@nixpkgs.nixlore.dev>
References: <206434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206434#issuecomment-1359206046
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this package has the general issue of not respecting stdenv.hostPlatform.isStatic

`nix build .#pkgsStatic.dumb-init` builds at master.

![image](https://user-images.githubusercontent.com/5861043/208655032-127d503c-fa33-466c-9860-0a50faa63123.png)

What do you suggest?
