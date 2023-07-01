From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sat, 01 Jul 2023 01:34:39 +0000
Message-ID: <177578.c1615342338@nixpkgs.nixlore.dev>
In-Reply-To: <177578@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#issuecomment-1615342338
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I'm already going to be renaming the all-packages.nix entries for godot, I'm contemplating Sandro's earlier suggestion to put some of the derivations like `godot-headless` and `godot-server` into the `godot` derivation's passthru, and removing them as top-level entries.  Are there any downsides to doing this?
