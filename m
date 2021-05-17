From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.requests: patch in CA bundles
Date: Mon, 17 May 2021 05:06:35 +0000
Message-ID: <123318.c841988034@nixpkgs.nixlore.dev>
In-Reply-To: <123318@nixpkgs.nixlore.dev>
References: <123318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123318#issuecomment-841988034
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, sorry, I think I've gotten something backwards - `$NIX_SSL_CERT_FILE`, when available, should be preferred over `/etc/ssl/certs/ca-certificates.crt`, not vice vers

Hmm, I don't think the distinction is super necessary. As it likely points to something valid if present. But I could also be wrong about this.
