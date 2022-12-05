From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve: add usable (overridden) python27
Date: Mon, 05 Dec 2022 14:14:29 +0000
Message-ID: <204023.c1337442257@nixpkgs.nixlore.dev>
In-Reply-To: <204023@nixpkgs.nixlore.dev>
References: <204023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204023#issuecomment-1337442257
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `system` is an alias, so this breaks eval without aliases enabled
> 
> We can use `stdenv.hostPlatform.system` instead. Would this work?

Created a PR: https://github.com/NixOS/nixpkgs/pull/204641
