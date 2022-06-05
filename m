From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry: don't use poetry2nix
Date: Sun, 05 Jun 2022 04:19:42 +0000
Message-ID: <176310.c1146738618@nixpkgs.nixlore.dev>
In-Reply-To: <176310@nixpkgs.nixlore.dev>
References: <176310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176310#issuecomment-1146738618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not only is this annoying and not welcome, the proposed change has serious implications to how Poetry behaves in `nix-shell`.

but that is a problem with ``nix-shell`` because it super impurely sources stdenv which basically sets up a build environment.
