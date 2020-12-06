From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: build NixOS/Nixpkgs manuals
Date: Sun, 06 Dec 2020 08:51:54 +0000
Message-ID: <106036.c739474017@nixpkgs.nixlore.dev>
In-Reply-To: <106036@nixpkgs.nixlore.dev>
References: <106036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106036#issuecomment-739474017
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> because
> 
> > abort this workflow if the stdenv-rebuild label is present or when the target branch is staging.
> 
> There is no point building in that case.

There might be a point, but it might be quite slow to build the manual in this case.
