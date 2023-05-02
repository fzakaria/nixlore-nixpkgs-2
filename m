From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Repackage node2nix generated packages using buildNpmPackage
Date: Tue, 02 May 2023 15:17:12 +0000
Message-ID: <229475.c1531660846@nixpkgs.nixlore.dev>
In-Reply-To: <229475@nixpkgs.nixlore.dev>
References: <229475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229475#issuecomment-1531660846
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt Should we make a `node-aliases.nix` kinda like Python has now (either in `top-level` or still in the `node-packages` dir)?

That way they are easy to find and turn into throws later (as for other aliases) and we can just make the node-packages `default.nix` optionally include it on `config.allowAliases`
