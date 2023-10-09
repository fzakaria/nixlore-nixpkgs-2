From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.arviz: 0.15.1 -> 0.16.1
Date: Mon, 09 Oct 2023 13:38:51 +0000
Message-ID: <259987.c1753034800@nixpkgs.nixlore.dev>
In-Reply-To: <259987@nixpkgs.nixlore.dev>
References: <259987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259987#issuecomment-1753034800
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-> `bambi` is broken on `master` as well. It is not caused by this update.

Result of `nixpkgs-review pr 259987` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.bambi
- python310Packages.bambi.dist

  4 packages built:

- python310Packages.arviz
- python310Packages.arviz.dist
- python310Packages.pymc
- python310Packages.pymc.dist
