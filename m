From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Go: Better subPackages and excludedPackages
Date: Wed, 13 Apr 2022 14:28:31 +0000
Message-ID: <161985.c1098120572@nixpkgs.nixlore.dev>
In-Reply-To: <161985@nixpkgs.nixlore.dev>
References: <161985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161985#issuecomment-1098120572
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into this with kubescape. I was trying to use excludedPackages and I was very confused when it wasn't working since I thought it had worked before

https://github.com/NixOS/nixpkgs/pull/168282/files#diff-1199902783e0ec4ac96a56a4e6219d055610efa991e6fc320da42d574ffb9dbeR35

---

is there any interest in moving `grep -q "$exclude" <<<$pkg && continue` into `buildGoDir` is this the way it'll be going forward?
