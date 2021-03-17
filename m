From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.ckcc-protocol: 1.0.3 -> 1.1.0
Date: Wed, 17 Mar 2021 06:12:49 +0000
Message-ID: <116585.c800824856@nixpkgs.nixlore.dev>
In-Reply-To: <116585@nixpkgs.nixlore.dev>
References: <116585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116585#issuecomment-800824856
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116585` at 505e963d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- electrum

  2 packages built successfully:

- python38Packages.ckcc-protocol <https://gist.github.com/5c61f9829a1a9977f27c4de8f6b9fb85>
- python39Packages.ckcc-protocol <https://gist.github.com/9271202c63cb6956d460ce17a609f9f5>

  1 suggestion:

- warning: unused-argument

Unused argument: `pytest`.
Near pkgs/development/python-modules/ckcc-protocol/default.nix:7:3:
```
  |
7 | , pytest
  |   ^
```
