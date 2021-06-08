From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam startup fails on missing `libpipewire-0.3.so.0` library
Date: Tue, 08 Jun 2021 03:23:38 +0000
Message-ID: <124308.c856408124@nixpkgs.nixlore.dev>
In-Reply-To: <124308@nixpkgs.nixlore.dev>
References: <124308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124308#issuecomment-856408124
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if anyone is still stuck with the `nix-shell` command that I had above, you might be able to use:
```
NIX_PATH=nixpkgs=https://github.com/jonringer/nixpkgs/archive/refs/heads/fix-steam-pipewire.tar.gz nix-shell -p steam --run steam
```
which will add pipewire, and make the steam check happy
