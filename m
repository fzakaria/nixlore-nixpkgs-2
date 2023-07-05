From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnm: init, libproxy: use libnm instead of full networkmanager
Date: Wed, 05 Jul 2023 21:39:38 +0000
Message-ID: <241762.c1622562261@nixpkgs.nixlore.dev>
In-Reply-To: <241762@nixpkgs.nixlore.dev>
References: <241762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241762#issuecomment-1622562261
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this makes sense in theory but for Nix, we probably care about build closure, so it will likely need more work.

Do you have numbers on the runtime closure reduction?

Why are you using separate flag for plug-ins?
