From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-doc,nix-plugin: fix by pinning to nix 2.5 (2.6 breaks)
Date: Wed, 06 Apr 2022 22:20:55 +0000
Message-ID: <163951.c1090870256@nixpkgs.nixlore.dev>
In-Reply-To: <163951@nixpkgs.nixlore.dev>
References: <163951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163951#issuecomment-1090870256
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks for pinging me. I have fixed the Nix compat issues upstream. For some reason (which I really do not understand; the relevant headers are definitely included), it was not resolving the appropriate functions. I have put in a shim to fix it.
