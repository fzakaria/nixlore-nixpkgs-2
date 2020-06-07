From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildRustPackage` needs improving or replacing - abuse of fixed-output derivations, etc.
Date: Sun, 07 Jun 2020 14:53:14 +0000
Message-ID: <89563.c640230885@nixpkgs.nixlore.dev>
In-Reply-To: <89563@nixpkgs.nixlore.dev>
References: <89563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89563#issuecomment-640230885
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should cargo test always run against debug, or the value of buildType

Fixed in https://github.com/NixOS/nixpkgs/pull/82342. (Currently only on staging though).

> Other alternative: https://github.com/edolstra/import-cargo

This seems nice! Is this just a POC or intendet to be used at some point? :)
