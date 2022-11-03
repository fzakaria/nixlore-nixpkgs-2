From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-dyndns: use toPythonApplication (fixes #198736)
Date: Thu, 03 Nov 2022 23:12:36 +0000
Message-ID: <198739.c1302777913@nixpkgs.nixlore.dev>
In-Reply-To: <198739@nixpkgs.nixlore.dev>
References: <198739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198739#issuecomment-1302777913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a little confused because the package must have been in python3Packages and then we don't want to use another relative path.

It is really strange to use a path outside of python-modules here https://github.com/NixOS/nixpkgs/blob/f888abe781de3a1eddb0c6dc655615f59ffaed64/pkgs/top-level/python-packages.nix#L1787

Either the directory moves into python-modles and we use the current approach or we move it completely outside and remove the entry in python-packages.nix. Is this purely a cli or can be used as a module?

---

@ofborg eval
