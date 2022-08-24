From: "genofire" <genofire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs/gnupg: Use `--disable-ccid` if pcscd is enabled.
Date: Wed, 24 Aug 2022 02:02:20 +0000
Message-ID: <184493.c1225085026@nixpkgs.nixlore.dev>
In-Reply-To: <184493@nixpkgs.nixlore.dev>
References: <184493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184493#issuecomment-1225085026
X-GitHub-Login: genofire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, would that fix my yubi-key access? after a few days, i got problem with gnupg, that i could not enter pin / does not find correct.

current i start an old nixos-rebuild, and it works fine again:
with warning of newer home-manager gpg-agent:
`gpg: WARNING: server 'gpg-agent' is older than us (2.3.6 < 2.3.7)`
