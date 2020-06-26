From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtomcrypt: fix CVE-2019-17362 (security)
Date: Fri, 26 Jun 2020 13:14:35 +0000
Message-ID: <91520.c650172454@nixpkgs.nixlore.dev>
In-Reply-To: <91520@nixpkgs.nixlore.dev>
References: <91520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91520#issuecomment-650172454
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 91520` [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:
- bitkeeper
<pre>error: Package ‘bitkeeper-7.3.1ce’ in /home/hexa/git/nixos/master/pkgs/applications/version-management/bitkeeper/default.nix:45 is marked as broken, refusing to evaluate.</pre>

  1 package built:
- libtomcrypt
