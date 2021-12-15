From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] vault{,bin}: 1.8.4 -> 1.9.0
Date: Wed, 15 Dec 2021 10:03:42 +0000
Message-ID: <150813.r832592051@nixpkgs.nixlore.dev>
In-Reply-To: <150813@nixpkgs.nixlore.dev>
References: <150813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150813#pullrequestreview-832592051
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The 1.9.0 includes some possibly breaking changes (some legacy env var have been removed https://github.com/hashicorp/vault/releases/tag/v1.9.0) so I'm not sure it is the right call to backport it to 21.11.

It would probably be better to upgrade to 1.8.6, WDYT?

https://github.com/hashicorp/vault/releases/tag/v1.8.5
https://github.com/hashicorp/vault/releases/tag/v1.8.6
