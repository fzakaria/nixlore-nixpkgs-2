From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages311.pysha3: replace with safe-pysha3
Date: Fri, 19 May 2023 14:28:53 +0000
Message-ID: <232845.c1554675390@nixpkgs.nixlore.dev>
In-Reply-To: <232845@nixpkgs.nixlore.dev>
References: <232845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232845#issuecomment-1554675390
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, assuming the packages would have otherwise been built successfully, this breaks builds for python < 3.9. This only affects eth-hash as far as I can tell.
