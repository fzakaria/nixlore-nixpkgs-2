From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.6.4 -> 3.7.0
Date: Thu, 10 Feb 2022 20:12:26 +0000
Message-ID: <158423.c1035449177@nixpkgs.nixlore.dev>
In-Reply-To: <158423@nixpkgs.nixlore.dev>
References: <158423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158423#issuecomment-1035449177
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As per [this notice](https://www.cert.ssi.gouv.fr/avis/CERTFR-2022-AVI-117/) from the CERT-FR (in French), this fixes a security vulnerability present in previous versions.

It just links to the [release announcement](http://www.postfix.org/announcements/postfix-3.7.0.html) which lists mitigations but no vulnerabilities.

> We should then also consider to update NixOS 21.11. Do we want to update it to 3.7.0, which is a new minor version? Otherwise, for 21.11, Postfix 3.6.5 also solves the vulnerability.

We can update to 3.6.5. Do you mind filing a PR?
