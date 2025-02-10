From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: can't get machine FQDN when resolved is enabled
Date: Mon, 10 Feb 2025 23:24:07 +0000
Message-ID: <132646.c2649480459@nixpkgs.nixlore.dev>
In-Reply-To: <132646@nixpkgs.nixlore.dev>
References: <132646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132646#issuecomment-2649480459
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Small, note if you end up here. There's a known regression ATM. Temporarily reverting [#362132](https://github.com/NixOS/nixpkgs/pull/362132) should fix the issue up until we find a proper fix.

@picnoir FWIW, I'm proposing to effectively revert #362132 in #380987 , as that also prevents resolving v6 addresses for the machine's local FQDN despite AAAA records being present in DNS and addresses configured. So that should also work around this issue, I suppose?
