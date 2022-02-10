From: "ejpcmac" <ejpcmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.6.4 -> 3.7.0
Date: Thu, 10 Feb 2022 19:39:52 +0000
Message-ID: <158423.c1035405835@nixpkgs.nixlore.dev>
In-Reply-To: <158423@nixpkgs.nixlore.dev>
References: <158423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158423#issuecomment-1035405835
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per [this notice](https://www.cert.ssi.gouv.fr/avis/CERTFR-2022-AVI-117/) from the CERT-FR (in French), this fixes a security vulnerability present in previous versions.

We should then also consider to update NixOS 21.11. Do we want to update it to 3.7.0, which is a new minor version? Otherwise, for 21.11, Postfix 3.6.5 also solves the vulnerability.
