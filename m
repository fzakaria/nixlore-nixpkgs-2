From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: add package option
Date: Mon, 24 Jul 2023 17:12:34 +0000
Message-ID: <219700.c1648292749@nixpkgs.nixlore.dev>
In-Reply-To: <219700@nixpkgs.nixlore.dev>
References: <219700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219700#issuecomment-1648292749
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen I specifically chose modules for specific packages which don't have multiple versions in nixpkgs to counter your argument. Heck, the `man*` modules even say:
> Useful to override configuration options used for the package.   

Which clearly shows that overriding with overlays is in fact *not* the convention.
