From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Sat, 18 Dec 2021 17:29:52 +0000
Message-ID: <149532.c997235034@nixpkgs.nixlore.dev>
In-Reply-To: <149532@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#issuecomment-997235034
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I find it surprising that a bunch of mere strings are causing such an issue. Perhaps the feature could be less strict, though I wouldn't have noticed in practice if you removed it.
> 
> it's not the strings that cause the issue, but how they are handled. the docs mechanism uses those strings as attrnames into `pkgs` and pulls the package description into the docs.

Perhaps these could be replaced by links to `search.nixos.org` or something. Using the `show=` query param, example: https://search.nixos.org/packages?show=hercules-ci-agent&sort=relevance&query=hercules-ci-agent
