From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml: enable parallel building
Date: Mon, 08 Nov 2021 22:15:43 +0000
Message-ID: <142723.c963624254@nixpkgs.nixlore.dev>
In-Reply-To: <142723@nixpkgs.nixlore.dev>
References: <142723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142723#issuecomment-963624254
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When/if `enableParallelBuilding = true;` becomes the default then `.nix` file will break. Thus yes, I'm pretty confident we need to change `4.00.1.nix` to at least specify `enableParallelBuilding = false;`.

So far it does it by having a verbatim copy of `generic.nix` to ease syncing changes between the two.
