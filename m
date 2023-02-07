From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: apply patch to fix delay_span_bug ICE
Date: Tue, 07 Feb 2023 14:43:30 +0000
Message-ID: <214792.c1420891058@nixpkgs.nixlore.dev>
In-Reply-To: <214792@nixpkgs.nixlore.dev>
References: <214792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214792#issuecomment-1420891058
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How urgent is the OpenSSL update?

[High severity](https://www.openssl.org/policies/secpolicy.html) per [the announcement](https://mta.openssl.org/pipermail/openssl-announce/2023-January/000248.html).

> perhaps we can just add back rust 1.66 for vector if we can't apply the patch in time?

I'd be open to that since it won't even have to hit staging.
