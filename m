From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: enable experimental features
Date: Thu, 24 Aug 2023 11:10:03 +0000
Message-ID: <251115.c1691477615@nixpkgs.nixlore.dev>
In-Reply-To: <251115@nixpkgs.nixlore.dev>
References: <251115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251115#issuecomment-1691477615
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (once again, I think waybar-hyprland should be brought back)

Each and every user is free to use the `.override { . . . }` design pattern.

Also, it would be ridiculous to create a new "package" (i.e. entry on `top-level/all-packages.nix`) for each 2^19 Boolean flag combinations of this single package.

Just create two or at most three entries for the most common and/or interesting use cases and the rest is left as an exercise to the user.
