From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: restore bash options -e/-u to the values they where before
Date: Sun, 23 Jan 2022 03:52:22 +0000
Message-ID: <156252.r860268456@nixpkgs.nixlore.dev>
In-Reply-To: <156252@nixpkgs.nixlore.dev>
References: <156252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156252#pullrequestreview-860268456
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Great idea!

Long term, I would like derivations to have to `set +eu` manually, and the `nix-shell` thing moved to a `shellHook` or similar, but this is a good stepping stone.

Reviewed-by: Ericson2314 <Ericson2314@users.noreply.github.com>
