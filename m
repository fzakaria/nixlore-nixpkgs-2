From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vaultwarden: Add update script to keep web vault in sync
Date: Wed, 15 Feb 2023 03:02:11 +0000
Message-ID: <205943.c1430684008@nixpkgs.nixlore.dev>
In-Reply-To: <205943@nixpkgs.nixlore.dev>
References: <205943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205943#issuecomment-1430684008
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Downgrade `vaultwarden.vault` to 2022.10.0, see https://github.com/dani-garcia/vaultwarden/releases/tag/1.26.0

Can a newer frontend actually cause incompatibilities? I'd think it's just another client that sends JSON to the server and Vaultwarden is definitely compatible with multiple versions of the desktop client.
