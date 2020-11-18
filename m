From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change all packages from "name" to "pname"+"version", remove all uses of meta.version and meta.tag
Date: Wed, 18 Nov 2020 14:54:15 +0000
Message-ID: <103997.c729731696@nixpkgs.nixlore.dev>
In-Reply-To: <103997@nixpkgs.nixlore.dev>
References: <103997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-729731696
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't remember if there's some thing with repology only using `pname` and `version`?

Repology just uses `pname` and `version` from `packages.json`, which are not the derivation attributes of the same name – the JSON fields are [created by parsing `name`](https://github.com/NixOS/nixos-channel-scripts/issues/39#issuecomment-530435181) :crying_cat_face: That is what is meant by Nix not knowing about `pname` and `version` attributes.
