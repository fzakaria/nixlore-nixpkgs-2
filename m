From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/vte: use vte without any GUI dependencies; nixos/no-x-libs: add vte
Date: Sun, 10 Dec 2023 20:43:38 +0000
Message-ID: <213783.c1849079031@nixpkgs.nixlore.dev>
In-Reply-To: <213783@nixpkgs.nixlore.dev>
References: <213783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213783#issuecomment-1849079031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me when building it with ``nix-build -E 'with import ./. {}; vte.override { gtkVersion = null; }'``
