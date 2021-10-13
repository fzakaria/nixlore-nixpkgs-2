From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gnome: Try to reduce output closure
Date: Wed, 13 Oct 2021 20:36:31 +0000
Message-ID: <141533.c942701001@nixpkgs.nixlore.dev>
In-Reply-To: <141533@nixpkgs.nixlore.dev>
References: <141533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141533#issuecomment-942701001
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix build -f nixos/release.nix iso_gnome.x86_64-linux && nix path-info -s result/
HEAD is now at ab9bbad9ea4 orca: move python dependencies to pythonPath
/nix/store/3y0gbchlnrhfr4hpb9r3q68c06q2w32k-nixos-gnome-21.11pre130979.gfedcba-x86_64-linux.iso  2145387736
```
This number seems actually 2M below the limit.
