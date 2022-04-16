From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Sat, 16 Apr 2022 11:41:27 +0000
Message-ID: <119132.c1100646091@nixpkgs.nixlore.dev>
In-Reply-To: <119132@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#issuecomment-1100646091
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

have a look at pkgs/servers/pleroma/default.nix
they should have the fix that you need. You need to override compilation of the mime crate.
