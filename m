From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sageWithDoc: clean up sagedoc.nix
Date: Thu, 19 May 2022 09:47:10 +0000
Message-ID: <173543.c1131481141@nixpkgs.nixlore.dev>
In-Reply-To: <173543@nixpkgs.nixlore.dev>
References: <173543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173543#issuecomment-1131481141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, everything still works if I completely delete `buildInputs` for `sagedoc`, the way things are currently set up. Should I just do that?

probably because strictDeps is false.
