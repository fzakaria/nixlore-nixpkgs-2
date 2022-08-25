From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.sphinxcontrib-openapi: unbreak, switch to cilium fork
Date: Thu, 25 Aug 2022 13:43:20 +0000
Message-ID: <188280.c1227281018@nixpkgs.nixlore.dev>
In-Reply-To: <188280@nixpkgs.nixlore.dev>
References: <188280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188280#issuecomment-1227281018
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This apparently got introduced in https://github.com/cilium/openapi/commit/a1d4fca2e7c3ae3cca69593baade1ebc297a12f (so I commented there).

We could probably just pin the commit before that instead of undoing the change in a patch but I'd rather see it fixed in `cilium/openapi `too.
