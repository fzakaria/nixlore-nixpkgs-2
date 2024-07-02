From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Tue, 02 Jul 2024 19:30:14 +0000
Message-ID: <122608.c2204179180@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-2204179180
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I've now fixed the pkgs/by-name CI failure (see https://github.com/NixOS/nixpkgs/pull/122608/commits/138a6730a316cf899aa47a20d1b06d58d0fc2c36) so I believe this should be ready to merge (can do a final squash if necessary). Not sure about the solution in the last commits for providing dev shell for package development but it's working for me (not as easy as running nix-shell in package dir, but I don't think it's possible due to import restriction)
