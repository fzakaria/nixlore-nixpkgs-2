From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] os-specific/linux/kernel: fix using manual config
Date: Mon, 18 Jan 2021 19:15:44 +0000
Message-ID: <109806.c762428761@nixpkgs.nixlore.dev>
In-Reply-To: <109806@nixpkgs.nixlore.dev>
References: <109806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109806#issuecomment-762428761
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On further examination, my error seems to be from usage of `linuxManualConfig` "incorrectly". When upgrading my system to master my prior usage ended up being breaking. It lacked having inherit lib, seems [documentation needs updating](https://nixos.org/manual/nixos/unstable/index.html#sec-linux-config-customizing) since #108938 wants to have lib available on the top-level.

Sorry for the noise.
