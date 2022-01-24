From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tree-sitter: 0.20.2 -> 0.20.4 and updater script fixes
Date: Mon, 24 Jan 2022 15:22:13 +0000
Message-ID: <156488.c1020214238@nixpkgs.nixlore.dev>
In-Reply-To: <156488@nixpkgs.nixlore.dev>
References: <156488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156488#issuecomment-1020214238
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvolosatovs curious that this seems to fix that for you, as you should still be on the old lua parser. I would have expected https://github.com/NixOS/nixpkgs/pull/156535 to at least be required.

Edit: unless of course you're using `:TSUpdate` and `:TSInstall`.
