From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change all packages from "name" to "pname"+"version", remove all uses of meta.version and meta.tag
Date: Wed, 18 Nov 2020 12:29:06 +0000
Message-ID: <103997.c729646282@nixpkgs.nixlore.dev>
In-Reply-To: <103997@nixpkgs.nixlore.dev>
References: <103997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-729646282
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, and it doesn't actually do anything since Nix doesn't know about those attributes. For instance, `nix-env -u` doesn't look at the version attribute.

This change is not neccessarily just about `nix` itself. I guess it also simplifies automation and such in `nixpkgs` itself, because the interface is better. E.g. extracting versions of all packages etc..
