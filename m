From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_production: 525.116.04 -> 535.54.03
Date: Thu, 22 Jun 2023 18:59:48 +0000
Message-ID: <237818.c1603169740@nixpkgs.nixlore.dev>
In-Reply-To: <237818@nixpkgs.nixlore.dev>
References: <237818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237818#issuecomment-1603169740
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My suggestion is to open a new issue so people who are experiencing issues can more easily find it.

~~After thinking it over some more this doesn't actually require backports or a new alias since the nvidia driver does not really use the nixpkgs cache anyway, so I can create a configuration snippet to build a backported driver people can use.~~
Nevermind, the way the builder is structured makes easy overrides impossible.
