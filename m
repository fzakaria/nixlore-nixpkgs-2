From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Automatically generate compiler and core-packages values of hackage2nix config
Date: Thu, 24 Nov 2022 02:07:35 +0000
Message-ID: <202621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202621
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The values of these options can easily be determined using `ghc --version`  and `ghc-pkg list`, so it should be very easy to just remove this part of the configuration from `main.yaml`  and generate it on demand in `regenerate-hackage-packages.nix`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202621
