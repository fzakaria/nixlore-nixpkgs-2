From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: support NIXPKGS_ALLOW_NONSOURCE=0
Date: Mon, 13 Jun 2022 19:06:53 +0000
Message-ID: <177549.c1154277176@nixpkgs.nixlore.dev>
In-Reply-To: <177549@nixpkgs.nixlore.dev>
References: <177549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177549#issuecomment-1154277176
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it make a bit more sense to invert it and compare it with `[ "" "0" ]` ?

Not setting it at all gives `""` so it wouldn't be quite that, but sure.
