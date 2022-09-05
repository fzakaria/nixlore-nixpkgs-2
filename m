From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Mon, 05 Sep 2022 14:15:06 +0000
Message-ID: <176025.c1237103297@nixpkgs.nixlore.dev>
In-Reply-To: <176025@nixpkgs.nixlore.dev>
References: <176025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176025#issuecomment-1237103297
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do you let your mautrix-whatsapp bridge log into matrix-synapse? I use https://github.com/devture/matrix-synapse-shared-secret-auth, which requires me to add something to `login_shared_secret_map`. This would cause the secret to be world-readable in the nix store, so I used the code from `matrix-telegram.nix`, so I can add `$MAUTRIX_WHATSAPP_BRIDGE_LOGIN_SHARED_SECRET` as a placeholder, which then gets substituted before running the daemon. But obviously, you don't do it that way. What do you do?
