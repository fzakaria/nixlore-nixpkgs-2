From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: do not override extraLibraries in default package
Date: Mon, 27 Mar 2023 23:53:49 +0000
Message-ID: <222624.c1486010620@nixpkgs.nixlore.dev>
In-Reply-To: <222624@nixpkgs.nixlore.dev>
References: <222624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222624#issuecomment-1486010620
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I understand it `override` comes from `makeOverridable` via `callPackage` and `overrideAttrs` from `mkDerivation`. We need the former to override steam's `extraLibraries` not `overrideAttrs`.

`override` also has a function form, this is what I am referring to.
