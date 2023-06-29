From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prefetch-npm-deps: use isahc instead of ureq
Date: Thu, 29 Jun 2023 11:50:31 +0000
Message-ID: <240419.c1612996668@nixpkgs.nixlore.dev>
In-Reply-To: <240419@nixpkgs.nixlore.dev>
References: <240419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240419#issuecomment-1612996668
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually looks like I didn't check ignoring SSL certificate, because my proxy somehow don't intercept connections to registry.npmjs.org. I've got a valid cloudflare certificate. But the derivation has `SSL_CERT_FILE=/no-cert-file.crt`, so I think it works anyway.
