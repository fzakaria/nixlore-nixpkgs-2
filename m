From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/generic-extlinux-compatible: don't copy to same fs
Date: Sun, 19 Jun 2022 18:55:26 +0000
Message-ID: <178191.r1011556899@nixpkgs.nixlore.dev>
In-Reply-To: <178191@nixpkgs.nixlore.dev>
References: <178191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178191#pullrequestreview-1011556899
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is feasible to avoid copies but I think having `boot.loader.generic-extlinux-compatible.copyKernels` would be better so
- bootloader configuration/behaviour is consistent across implementations
- users can en/disable it explicitly
