From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kresd: add RFC 42 style .settings [experimental]
Date: Tue, 29 Apr 2025 14:52:03 +0000
Message-ID: <154610.c2839226466@nixpkgs.nixlore.dev>
In-Reply-To: <154610@nixpkgs.nixlore.dev>
References: <154610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154610#issuecomment-2839226466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I guess you're not interested in [5.x](https://github.com/NixOS/nixpkgs/pull/402568) anymore?

We have an extra deployment for our mailserver which doesn't use openresolvers as an upstream due to block lists. 😅 For normal internet surfing that turned out to be a bit slower than we would like it but I can test both if you'd like.

> Yes, perhaps we'd best keep the 5.x service and add 6.x separately. Maybe with (even the service having) the preferred name knot-resolver or knot-resolver6 like in some other distros.

Yep, I ended up doing the same as the migration was not 100% smooth which could be because the module isn't fully complete yet.
