From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: fix shell completion
Date: Tue, 27 Apr 2021 18:04:55 +0000
Message-ID: <120901.c827805105@nixpkgs.nixlore.dev>
In-Reply-To: <120901@nixpkgs.nixlore.dev>
References: <120901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120901#issuecomment-827805105
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120901` at 14517b9e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- azure-cli

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'cryptography>=2.3.1,<3.0.0' doesn't match anything in file 'setup.py'
Near pkgs/tools/admin/azure-cli/default.nix:257:0:
```
    |
257 |     description = "Next generation multi-platform command line experience for Azure";
    | ^
```
--------

Result of `nixpkgs-review pr 120901` at 14517b9e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- azure-cli

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'cryptography>=2.3.1,<3.0.0' doesn't match anything in file 'setup.py'
Near pkgs/tools/admin/azure-cli/default.nix:257:0:
```
    |
257 |     description = "Next generation multi-platform command line experience for Azure";
    | ^
```
