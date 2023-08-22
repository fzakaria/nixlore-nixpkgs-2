From: "enlf-dev" <enlf-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xmedcon : proposals for nix systems without gnome
Date: Tue, 22 Aug 2023 18:09:31 +0000
Message-ID: <250800.c1688681636@nixpkgs.nixlore.dev>
In-Reply-To: <250800@nixpkgs.nixlore.dev>
References: <250800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250800#issuecomment-1688681636
X-GitHub-Login: enlf-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

The wrapGAppsHook seems needed on systems without gnome. Otherwise gui crashes (see also issue [16285](https://github.com/NixOS/nixpkgs/issues/16285))

The homepage is set to the main url.

A shell hook is added to get those required schemas in a nix-shell.

The hicolor-icon-theme is added due to warnings of not finding icon(s) (optional).

Greetings,
Erik
