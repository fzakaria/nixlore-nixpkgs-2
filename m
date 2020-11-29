From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: add host platform to rlib hash suffix
Date: Sun, 29 Nov 2020 05:53:41 +0000
Message-ID: <105305.c735348220@nixpkgs.nixlore.dev>
In-Reply-To: <105305@nixpkgs.nixlore.dev>
References: <105305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105305#issuecomment-735348220
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I would just focus on testing that things that shouldn't be equal indeed are. Nix makes it very easy to make it deterministic, but leaves it to the other to make the equivalence class sufficiently fine-grained.
