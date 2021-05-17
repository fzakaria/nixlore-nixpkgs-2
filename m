From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.requests: patch in CA bundles
Date: Mon, 17 May 2021 04:51:26 +0000
Message-ID: <123318.c841982466@nixpkgs.nixlore.dev>
In-Reply-To: <123318@nixpkgs.nixlore.dev>
References: <123318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123318#issuecomment-841982466
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Actually, sorry, I think I've gotten something backwards - `$NIX_SSL_CERT_FILE`, when available, should be preferred over `/etc/ssl/certs/ca-certificates.crt`, not vice versa. There was some argument about that ordering on #8247, but the current state of nixpkgs, e.g. in the patches to openssl, seem to reflect that `$NIX_SSL_CERT_FILE` takes precedence. I'll reverse the order of those two and rebase.~~

EDIT: fixed.
