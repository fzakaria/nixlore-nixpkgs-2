From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: substitute secrets in config file at runtime
Date: Mon, 15 Feb 2021 21:54:31 +0000
Message-ID: <112966.c779464768@nixpkgs.nixlore.dev>
In-Reply-To: <112966@nixpkgs.nixlore.dev>
References: <112966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112966#issuecomment-779464768
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand this correctly, this adds a level of indirection when the user wants to set a secret, requiring them to create new temporary matcing symbols in both the configuration and the environment files.

I'd prefer having https://github.com/tulir/mautrix-telegram/issues/584 fixed instead so that the environment variables can also be used for the one problematic key by the software itself. I'll try to take a look at it soon™.
