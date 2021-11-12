From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [darwin] rustPlatform.buildRustPackage: do not add libiconv to buildInputs
Date: Fri, 12 Nov 2021 15:17:22 +0000
Message-ID: <122231.c967195493@nixpkgs.nixlore.dev>
In-Reply-To: <122231@nixpkgs.nixlore.dev>
References: <122231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122231#issuecomment-967195493
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > From a quick look, lorri seems to use Carnix? Carnix doesn't use `buildRustPackage`, but `buildRusetCrate`, so an override needs to be added to
> 
> The PR I linked actually switches it over to crate2nix since carnix is super out of date at this point and failed with the newer lock file format.

crate2nix also uses `buildRustCrate`.
