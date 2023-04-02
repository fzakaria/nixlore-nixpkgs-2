From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Sun, 02 Apr 2023 01:18:57 +0000
Message-ID: <223664.c1493191449@nixpkgs.nixlore.dev>
In-Reply-To: <223664@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#issuecomment-1493191449
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on master after the autopatchelfhook-ed cudatoolkit has been merged, and verified that cudatoolkit hasn't been broken:

```console
❯ nix-build with-my-cuda.nix -A cudaPackages.cudatoolkit.lib -A cudaPackages_10.cudatoolkit
/nix/store/41148pnxfdm0gm9v4v2rxvdzf7cajyw9-cudatoolkit-11.7.0-lib
/nix/store/mb09vkz04pbgbjy08g04bz8s5qw9zp9h-cudatoolkit-10.2.89
```
