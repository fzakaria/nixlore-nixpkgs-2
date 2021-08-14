From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] libffi: disable new static trampolines feature
Date: Sat, 14 Aug 2021 23:22:42 +0000
Message-ID: <133821.c898970173@nixpkgs.nixlore.dev>
In-Reply-To: <133821@nixpkgs.nixlore.dev>
References: <133821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133821#issuecomment-898970173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah true. Would you prefer this be controlled by a `withStaticTramp ? true` feature? Then we'd only have to disable it for problematic packages such as ghc and gobject-introspection/glib, avoiding the stdenv rebuild. The downside would be some closure bloat when both flavors of libffi are used by dependencies.

Do we know if only those packages need it or do we need to hunt them down the next 2 weeks? I'd rather rebuild stdenv than doing a bug hunt journey.
