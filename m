From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: fix darwin build
Date: Mon, 14 Feb 2022 13:08:23 +0000
Message-ID: <159937.c1039065608@nixpkgs.nixlore.dev>
In-Reply-To: <159937@nixpkgs.nixlore.dev>
References: <159937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159937#issuecomment-1039065608
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben no sure if you know how to fix the aarch64 darwin failure, I've got it building fine on x86_64 (I'm running nixpkgs-review right now).
If you have an idea of how to fix the failure for aarch64, I'm happy to include something in this PR, otherwise, should we merge to fix at least the x86_64 and take care of aarch64 in  a subsequent PR ?
