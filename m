From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use unix socket for redis
Date: Thu, 16 Nov 2023 09:42:34 +0000
Message-ID: <117501.c1814099576@nixpkgs.nixlore.dev>
In-Reply-To: <117501@nixpkgs.nixlore.dev>
References: <117501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117501#issuecomment-1814099576
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR not only adds remote database support. There is also support for connection via socket and encryption with password.

Okay, socket transport would be nice to have. Transport encryption and authentication only seems necessary to me when using non-socket transport.

But could you please answer my question, wether you actually need this? Or make a case who else needs this?
