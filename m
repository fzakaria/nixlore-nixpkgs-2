From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-live-desktop: 2.42.0 -> 2.43.1
Date: Mon, 20 Jun 2022 11:03:39 +0000
Message-ID: <178316.c1160306053@nixpkgs.nixlore.dev>
In-Reply-To: <178316@nixpkgs.nixlore.dev>
References: <178316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178316#issuecomment-1160306053
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MGenerowicz Here's the process I followed to update this package:
- Clone nixpkgs
- Update the version field in `pkgs/applications/blockchains/ledger-live-desktop/default.nix`
- Inside the nixpkgs folder do: `nix-build -A ledger-live-desktop`
- Check the error with mismatched hash and then copy the expected hash to the derivation file above
- Run `nix-build` again as above
- The built package exists in the `result` folder, test the package with `./result/bin/ledger-live-desktop`
