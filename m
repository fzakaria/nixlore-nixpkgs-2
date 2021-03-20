From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo nixos-rebuild switch --upgrade: trollius-2.2.post1 not supported for interpreter python3.8
Date: Sat, 20 Mar 2021 04:03:22 +0000
Message-ID: <116950.c803240758@nixpkgs.nixlore.dev>
In-Reply-To: <116950@nixpkgs.nixlore.dev>
References: <116950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116950#issuecomment-803240758
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not broken here:
```
# nix-build channel:nixpkgs-unstable -A python3Packages.APScheduler
this path will be fetched (0.07 MiB download, 0.36 MiB unpacked):
  /nix/store/z8kma27nak1wg19574fsjs76jl9qlkqb-python3.8-APScheduler-3.7.0
copying path '/nix/store/z8kma27nak1wg19574fsjs76jl9qlkqb-python3.8-APScheduler-3.7.0' from 'https://cache.nixos.org'...
/nix/store/z8kma27nak1wg19574fsjs76jl9qlkqb-python3.8-APScheduler-3.7.0
```
