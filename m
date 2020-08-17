From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.qiskit-aer fails if you have too many cores
Date: Mon, 17 Aug 2020 20:43:58 +0000
Message-ID: <95527.c675104636@nixpkgs.nixlore.dev>
In-Reply-To: <95527@nixpkgs.nixlore.dev>
References: <95527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95527#issuecomment-675104636
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dropped my `nix.buildCores` to 32 on my server. I was also getting build errors with ninja.
