From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3: fix overriding of interpreters, closes #163639
Date: Fri, 03 Jan 2025 04:31:38 +0000
Message-ID: <169475.c2568681094@nixpkgs.nixlore.dev>
In-Reply-To: <169475@nixpkgs.nixlore.dev>
References: <169475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169475#issuecomment-2568681094
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyways, can we please revert this change for now?

I would like to teach people how to use nix for cross compilation, but right now it's fundamentally broken for many setups. This seems like a more important issue to fix than build time closure size optimization which this change seems to be about.
