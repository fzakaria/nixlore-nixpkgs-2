From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] vscodium: 1.59.1 -> 1.60.0
Date: Mon, 13 Sep 2021 11:49:46 +0000
Message-ID: <137439.c918113557@nixpkgs.nixlore.dev>
In-Reply-To: <137439@nixpkgs.nixlore.dev>
References: <137439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137439#issuecomment-918113557
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @drupol What is the reason we need to backport this?

VSCode has its own package manager for extensions, they tend to break on older versions so we want to keep it updated in stable. It also explicitly requests in a comment in the derivation file:

https://github.com/NixOS/nixpkgs/blob/0602caca994542764e3ff44c107d56c91d18abc1/pkgs/applications/editors/vscode/vscodium.nix#L34-L35
