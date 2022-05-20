From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sageWithDoc: clean up sagedoc.nix
Date: Fri, 20 May 2022 17:52:44 +0000
Message-ID: <173543.c1133167896@nixpkgs.nixlore.dev>
In-Reply-To: <173543@nixpkgs.nixlore.dev>
References: <173543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173543#issuecomment-1133167896
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works even with `strictDeps = true` (in `sagedoc.nix`, that is). Perhaps this is to be expected, since we call `${sage-with-env}/bin/sage` explicitly in Sagedoc and the wrapper has all the proper deps.
