From: "bsima" <bsima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add cgit sub-service (v2)
Date: Wed, 28 Apr 2021 02:28:08 +0000
Message-ID: <110270.c828093767@nixpkgs.nixlore.dev>
In-Reply-To: <110270@nixpkgs.nixlore.dev>
References: <110270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110270#issuecomment-828093767
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  But what's wrong with adding its own module in its own namespace

This is what gitweb does. We have `services.gitweb` for gitweb-specific configuration, and then `nginx.gitweb` and `lighttpd.gitweb` for the networking stuff. Sounds reasonable to me.

That said I have this PR applied to my config and its working, proof: https://simatime.com/git/nixpkgs.git/
