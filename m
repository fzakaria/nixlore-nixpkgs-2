From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-21.05] mblaze: fix mcom to use file utility.
Date: Mon, 31 May 2021 01:18:26 +0000
Message-ID: <125015.c851105774@nixpkgs.nixlore.dev>
In-Reply-To: <125015@nixpkgs.nixlore.dev>
References: <125015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125015#issuecomment-851105774
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125015` at aa2efdf9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mblaze

  3 suggestions:

- warning: unused-argument

Unused argument: `less`.
Near pkgs/applications/networking/mailreaders/mblaze/default.nix:2:22:
```
  |
2 | , installShellFiles, less, lib, libiconv, makeWrapper, nano, stdenv, ruby
  |                      ^
```
- warning: unused-argument

Unused argument: `nano`.
Near pkgs/applications/networking/mailreaders/mblaze/default.nix:2:56:
```
  |
2 | , installShellFiles, less, lib, libiconv, makeWrapper, nano, stdenv, ruby
  |                                                        ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/networking/mailreaders/mblaze/default.nix:1:31:
```
  |
1 | { coreutils, fetchFromGitHub, fetchpatch, file, gawk, gnugrep, gnused
  |                               ^
```
--------

Result of `nixpkgs-review pr 125015` at aa2efdf9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mblaze
