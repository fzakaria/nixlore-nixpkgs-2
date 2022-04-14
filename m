From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jax: fix build when testing against jaxlibWithCuda
Date: Thu, 14 Apr 2022 21:12:10 +0000
Message-ID: <168707.c1099625763@nixpkgs.nixlore.dev>
In-Reply-To: <168707@nixpkgs.nixlore.dev>
References: <168707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168707#issuecomment-1099625763
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm this fixes `jax` when checked against cuda-enabled jaxlib (and with https://github.com/NixOS/nixpkgs/pull/168476 reverted)
