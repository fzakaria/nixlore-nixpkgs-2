From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.numpyro: 0.13.0 -> 0.13.2
Date: Thu, 05 Oct 2023 15:23:17 +0000
Message-ID: <259131.c1749125841@nixpkgs.nixlore.dev>
In-Reply-To: <259131@nixpkgs.nixlore.dev>
References: <259131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259131#issuecomment-1749125841
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bambi` and `pymc` are also broken on master.

Result of `nixpkgs-review pr 259131` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.bambi
- python310Packages.bambi.dist
- python310Packages.pymc
- python310Packages.pymc.dist

  6 packages built:

- python310Packages.arviz
- python310Packages.arviz.dist
- python310Packages.numpyro
- python310Packages.numpyro.dist
- python311Packages.numpyro
- python311Packages.numpyro.dist
