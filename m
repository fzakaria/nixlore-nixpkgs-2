From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qhull: add fixDarwinDylibNames
Date: Thu, 27 May 2021 16:55:11 +0000
Message-ID: <124578.c849789464@nixpkgs.nixlore.dev>
In-Reply-To: <124578@nixpkgs.nixlore.dev>
References: <124578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124578#issuecomment-849789464
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the cartopy build on my mac:
```
$ nix-build -A python38Packages.cartopy                                                                                                                                                                                                                                      
/nix/store/q2r1xi3k1aqs3xhj35rk8d5plf0fbc20-python3.8-cartopy-0.19.0.post1
```
