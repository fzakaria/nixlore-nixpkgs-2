From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conftest: return to less ldflags
Date: Thu, 19 Nov 2020 19:00:01 +0000
Message-ID: <104293.c730573331@nixpkgs.nixlore.dev>
In-Reply-To: <104293@nixpkgs.nixlore.dev>
References: <104293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104293#issuecomment-730573331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> size reduction is nothing to stick your nose up at.

It is. If we would that treewide it would be a bad decision.

``-s -w`` strip debugging information we don't need. It is fine to have them. We have them 103 times in nixpkgs (https://github.com/NixOS/nixpkgs/search?q=-ldflags%3D-s+-w) and it should probably be a default.

This PR should be closed.
