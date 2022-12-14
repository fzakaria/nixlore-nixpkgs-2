From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode, vscodium: 1.73.1 -> 1.74.0
Date: Wed, 14 Dec 2022 00:33:17 +0000
Message-ID: <205080.c1350175549@nixpkgs.nixlore.dev>
In-Reply-To: <205080@nixpkgs.nixlore.dev>
References: <205080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205080#issuecomment-1350175549
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `vscode-fhs` is likely still broken after this and will require some butchery on the wrapper script since the `extensions.json` would have to be writable to still install extensions outside of Nix.
