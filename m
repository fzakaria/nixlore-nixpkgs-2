From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: remove empty host key files before generating new ones
Date: Wed, 04 May 2022 12:00:31 +0000
Message-ID: <171490.r961735789@nixpkgs.nixlore.dev>
In-Reply-To: <171490@nixpkgs.nixlore.dev>
References: <171490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171490#pullrequestreview-961735789
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks good. might also make sense to `sync` the generated keys and the directory they're in for extra power loss safety.

Reviewed-by: pennae <pennae@users.noreply.github.com>
