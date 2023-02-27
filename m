From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] nixos/headscale: Update openidconnect options to be in sync with package
Date: Mon, 27 Feb 2023 10:17:13 +0000
Message-ID: <215438.c1446059900@nixpkgs.nixlore.dev>
In-Reply-To: <215438@nixpkgs.nixlore.dev>
References: <215438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215438#issuecomment-1446059900
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so that it's at all possible to configure oidc on 22.11

It is _possible_, but its a bit opaque by passing it to the [`services.headscale.settings`](https://search.nixos.org/options?channel=22.11&show=services.headscale.settings&from=0&size=50&sort=relevance&type=packages&query=headscale.settings).

Otherwise I am happy with getting them in as long as we also get it in `master`.
