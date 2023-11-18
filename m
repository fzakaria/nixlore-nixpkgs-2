From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neo4j launch failure: Read-only file system
Date: Sat, 18 Nov 2023 21:23:23 +0000
Message-ID: <259542.c1817646233@nixpkgs.nixlore.dev>
In-Reply-To: <259542@nixpkgs.nixlore.dev>
References: <259542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259542#issuecomment-1817646233
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The run dir is changed in the module
https://github.com/NixOS/nixpkgs/blob/965f3a22ad779fd2b7ceb48d742ba24491fc9bce/nixos/modules/services/databases/neo4j.nix#L56

The config isn't used when running outside the systemd service
https://github.com/NixOS/nixpkgs/blob/965f3a22ad779fd2b7ceb48d742ba24491fc9bce/nixos/modules/services/databases/neo4j.nix#L593-L625
