From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode, vscodium: 1.73.1 -> 1.74.0
Date: Tue, 13 Dec 2022 18:00:32 +0000
Message-ID: <205080.c1349315273@nixpkgs.nixlore.dev>
In-Reply-To: <205080@nixpkgs.nixlore.dev>
References: <205080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205080#issuecomment-1349315273
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn’t work for me. I tried building my home-manager configuration with a nixpkgs set to this PR’s head and VS Code still boots w/o extensions. For reference, my configuration: https://github.com/schuelermine/home-manager-configuration/tree/test/205080 (I had added a `nixpkgs-test` input in flake.nix and an overlay in config/vscode.nix that uses `nixpkgs-test`)

EDIT: Maybe this is a home-manager issue? It probably is… `extensions.json` would need to be put in the extensions folder, I think.
