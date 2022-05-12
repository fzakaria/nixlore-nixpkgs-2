From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: check cargoSha256 in update script
Date: Thu, 12 May 2022 00:16:50 +0000
Message-ID: <162815.c1124401859@nixpkgs.nixlore.dev>
In-Reply-To: <162815@nixpkgs.nixlore.dev>
References: <162815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162815#issuecomment-1124401859
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

instead of parsing overrides.nix, can't you generate the cargo shasums along in generated.nix or in another file loaded by overrides.nix ? As for identifying rust-based plugins, can you look for .cargo files in their src ? worst case, we can add a boolean in the vim-plugin-names csv
