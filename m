From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: build cargoDeps with `pname`
Date: Thu, 11 Feb 2021 14:03:23 +0000
Message-ID: <112764.c777480911@nixpkgs.nixlore.dev>
In-Reply-To: <112764@nixpkgs.nixlore.dev>
References: <112764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112764#issuecomment-777480911
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am actually in favor of this given that we have
> 
> https://github.com/NixOS/nixpkgs/blob/65aeed59c52c572eccdf9237ce45d9fb0fd18b91/pkgs/build-support/rust/default.nix#L172
> 
> to catch user error. Across different packages makes more sense to have it.

If we make such a breaking change, maybe we should remove dependence on `pname` as well?
