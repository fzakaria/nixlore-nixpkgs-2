From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: set extraDomainNames for acme
Date: Sat, 01 Jul 2023 20:53:51 +0000
Message-ID: <239982.c1616110434@nixpkgs.nixlore.dev>
In-Reply-To: <239982@nixpkgs.nixlore.dev>
References: <239982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239982#issuecomment-1616110434
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit late to the party, but yeah, Caddy does support a variant of this via events using e.g. https://github.com/mholt/caddy-events-exec

But that is still in a somewhat early stage, and building Caddy with plugins in nixpkgs is quite a hassle as of right now, unfortunately.
See #14671
