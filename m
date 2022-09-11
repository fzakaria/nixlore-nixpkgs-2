From: "ul" <ul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install packages in user environment anymore on NixOS (22.05) `error: this derivation has bad 'meta.outputsToInstall' `
Date: Sun, 11 Sep 2022 05:46:08 +0000
Message-ID: <189555.c1242892415@nixpkgs.nixlore.dev>
In-Reply-To: <189555@nixpkgs.nixlore.dev>
References: <189555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189555#issuecomment-1242892415
X-GitHub-Login: ul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW my problem was resolved by running `nix-env -u --always` (the `--always` flag is what made the difference and fixed the setup).
