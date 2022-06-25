From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs.nix: Ignore the default system in check
Date: Sat, 25 Jun 2022 08:43:31 +0000
Message-ID: <178958.c1166230064@nixpkgs.nixlore.dev>
In-Reply-To: <178958@nixpkgs.nixlore.dev>
References: <178958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178958#issuecomment-1166230064
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't able to build the test on my machine for a different reason, so let's see if ofborg is any use when we don't ask it to traverse based on `recurseIntoAttrs`.

@ofborg test installer.simple
