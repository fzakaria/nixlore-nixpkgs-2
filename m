From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromedriver: 91.0.4472.101 -> 92.0.4515.43 and aarch64-darwin support
Date: Sat, 03 Jul 2021 07:07:30 +0000
Message-ID: <128979.r698572834@nixpkgs.nixlore.dev>
In-Reply-To: <128979@nixpkgs.nixlore.dev>
References: <128979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128979#pullrequestreview-698572834
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

aarch64-darwin support sounds good to me but there are two additional requirements here:
1) The `chromedriver` version must be compatible with the stable Chrom{e,ium} release: https://chromedriver.chromium.org/downloads/version-selection (I guess we could consider extending the Nix expressions to support the beta channel as well if required).
2) `upstream-info.json` must be generated automatically via `pkgs/applications/networking/browsers/chromium/update.py`
