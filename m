From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nix-gitignore: Optimise performance"
Date: Mon, 04 Jan 2021 21:31:31 +0000
Message-ID: <107715.c754231789@nixpkgs.nixlore.dev>
In-Reply-To: <107715@nixpkgs.nixlore.dev>
References: <107715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107715#issuecomment-754231789
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the optimized code cannot be fixed to take negative patterns into account it is still possible to do as follows
* if there are any negative patterns
* then use the old slow code
* else use the new shiny code
