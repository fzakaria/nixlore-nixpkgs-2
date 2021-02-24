From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildRustPackage` needs improving or replacing - abuse of fixed-output derivations, etc.
Date: Wed, 24 Feb 2021 14:12:40 +0000
Message-ID: <89563.c785103336@nixpkgs.nixlore.dev>
In-Reply-To: <89563@nixpkgs.nixlore.dev>
References: <89563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89563#issuecomment-785103336
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer 
> One issue I can see with cargo as well, is that it allows for many versions of the same package to be used by a single build (dependencies may require different versions)

Note that currently implementation of `buildRustCrate`/crate2nix cannot handle the case when one package directly depends on two different version of the same crate. See #70270
