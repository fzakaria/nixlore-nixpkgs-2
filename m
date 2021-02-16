From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailnag: 2.1.0 -> 2.2.0
Date: Tue, 16 Feb 2021 08:57:23 +0000
Message-ID: <113277.c779686694@nixpkgs.nixlore.dev>
In-Reply-To: <113277@nixpkgs.nixlore.dev>
References: <113277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113277#issuecomment-779686694
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113277` at 981fb497 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- mailnag <https://gist.github.com/99d3ff1272d93a4a95485a10f7da45f6>
- mailnagWithPlugins <https://gist.github.com/dbebdaeda0939bf77e020afec0285c94>

  1 suggestion:

- warning: unused-argument

Unused argument: `callPackage`.
Near pkgs/applications/networking/mailreaders/mailnag/default.nix:2:3:
```
  |
2 | , callPackage
  |   ^
```
