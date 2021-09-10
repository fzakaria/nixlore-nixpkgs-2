From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multimc: add Microsoft account support
Date: Fri, 10 Sep 2021 21:19:43 +0000
Message-ID: <137147.c917218773@nixpkgs.nixlore.dev>
In-Reply-To: <137147@nixpkgs.nixlore.dev>
References: <137147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137147#issuecomment-917218773
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue ended up being pretty simple... it's an argument to `multimc`, not Nixpkgs itself. Running `nix-build -E '(import (builtins.fetchTarball https://github.com/leo60228/nixpkgs/archive/refs/heads/mmc-microsoft.tar.gz) {}).multimc.override { msaClientID = "<some client id>"; }'` works.
