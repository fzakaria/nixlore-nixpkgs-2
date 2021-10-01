From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] haskellPackages: update stackage and hackage
Date: Fri, 01 Oct 2021 11:42:02 +0000
Message-ID: <139967.c932155383@nixpkgs.nixlore.dev>
In-Reply-To: <139967@nixpkgs.nixlore.dev>
References: <139967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139967#issuecomment-932155383
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could of course also opt to not care. :) In the current case appending `--ghc-option=-Wno-deprecations` to `configureFlags` should fix the issue if I understand it correctly.
