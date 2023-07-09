From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iina: fix 1.3.2 hash mismatch and add passthru.updateScript
Date: Sun, 09 Jul 2023 20:17:53 +0000
Message-ID: <242520.c1627815406@nixpkgs.nixlore.dev>
In-Reply-To: <242520@nixpkgs.nixlore.dev>
References: <242520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242520#issuecomment-1627815406
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the update script cannot prevent the hash mismatch in this case, see https://github.com/iina/iina/discussions/4479#discussioncomment-6392096.

Also, why not simply set `passthru.updateScript` to `nix-update-script { }` or `gitUpdater { }` instead of handcrafting one?
