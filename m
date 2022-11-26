From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanidm: 1.1.0-alpha.9 -> 1.1.0-alpha.10
Date: Sat, 26 Nov 2022 19:07:35 +0000
Message-ID: <200354.c1328098845@nixpkgs.nixlore.dev>
In-Reply-To: <200354@nixpkgs.nixlore.dev>
References: <200354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200354#issuecomment-1328098845
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here’s a commit that adds release notes: https://github.com/NixOS/nixpkgs/commit/d64b9cd11c16680050fd9c03d2cbfa351e9a2aab

- `kanidm` has been updated to 1.1.0-alpha.10 and now requires a tls certificate and key. It will always start an https and – if enabled – an ldaps server and no http and ldap server anymore.
