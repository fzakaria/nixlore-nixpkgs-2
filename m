From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: fix wrong inherit that passes on the nodes attrs
Date: Tue, 27 Oct 2020 00:26:20 +0000
Message-ID: <101805.r517267151@nixpkgs.nixlore.dev>
In-Reply-To: <101805@nixpkgs.nixlore.dev>
References: <101805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101805#pullrequestreview-517267151
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM, `nix-build nixos/release-combined.nix -A nixpkgs.tarball` builds a tarball successfully.

```
$ nix path-info -Sh ./result
/nix/store/4gvbw090qrk9yyn50f9mirvhxprafl6b-nixpkgs-tarball-21.03pre56789.gfedcba	  21.3M
```

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
