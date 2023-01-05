From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iay: use `mkPackageOptionMD`
Date: Thu, 05 Jan 2023 19:15:58 +0000
Message-ID: <209199.c1372628382@nixpkgs.nixlore.dev>
In-Reply-To: <209199@nixpkgs.nixlore.dev>
References: <209199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209199#issuecomment-1372628382
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works for me on master even _before_ this PR:
```
nix build -f nixos/release-combined.nix nixos.manual.x86_64-linux
```

Maybe it's interaction with some change in `master..staging-next`?
