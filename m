From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-systemd-exporter: Init at 0.4.0
Date: Wed, 17 Feb 2021 07:46:19 +0000
Message-ID: <113370.c780371240@nixpkgs.nixlore.dev>
In-Reply-To: <113370@nixpkgs.nixlore.dev>
References: <113370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113370#issuecomment-780371240
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113370` at 5332ccea run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.nixos-functions.nixos-test

  1 package built:

- prometheus-systemd-exporter <https://gist.github.com/8d8f674a2e4170c868e1541d6ca7cc0c>

  1 suggestion:

- warning: unused-argument

Unused argument: `nixosTests`.
Near pkgs/servers/monitoring/prometheus/systemd-exporter.nix:1:40:
```
  |
1 | { lib, buildGoModule, fetchFromGitHub, nixosTests }:
  |                                        ^
```
