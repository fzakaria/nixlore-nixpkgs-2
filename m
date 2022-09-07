From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Wed, 07 Sep 2022 21:45:34 +0000
Message-ID: <176025.c1239931141@nixpkgs.nixlore.dev>
In-Reply-To: <176025@nixpkgs.nixlore.dev>
References: <176025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176025#issuecomment-1239931141
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do you let your mautrix-whatsapp bridge log into matrix-synapse? I use https://github.com/devture/matrix-synapse-shared-secret-auth, which requires me to add something to `login_shared_secret_map`. This would cause the secret to be world-readable in the nix store, so I used the code from `matrix-telegram.nix`, so I can add `$MAUTRIX_WHATSAPP_BRIDGE_LOGIN_SHARED_SECRET` as a placeholder, which then gets substituted before running the daemon. But obviously, you don't do it that way. What do you do?

I'm not sure that I understand correctly your question ... I have nothing to give for authentification from bridge to synapse server ... Maybe I didn't get correctly authentification process for this bridge ?
