From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pigallery2: init at 1.9.3
Date: Wed, 04 Jun 2025 17:56:47 +0000
Message-ID: <198237.c2940902029@nixpkgs.nixlore.dev>
In-Reply-To: <198237@nixpkgs.nixlore.dev>
References: <198237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198237#issuecomment-2940902029
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @GaetanLepage do you still plan to work on this?  If so, you can try overriding a vips-8.12.2 and add that to buildInputs, then add pkg-config to nativeBuildInputs.

You can do something similar to:
- https://git.sr.ht/~prince213/nix-packages/tree/main/item/pkgs/nodebb/default.nix#L28; and
- https://git.sr.ht/~prince213/nix-packages/tree/main/item/pkgs/vips_8_14_5/default.nix.
