From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prettierd: init at 0.23.3
Date: Sun, 14 May 2023 13:29:01 +0000
Message-ID: <231712.c1546901029@nixpkgs.nixlore.dev>
In-Reply-To: <231712@nixpkgs.nixlore.dev>
References: <231712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231712#issuecomment-1546901029
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think to package a node module like this you need to provide the hash to the deps, like explained in here : https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md
> 
> This is using mkYarnPackage, which doesn't have a hash option. I believe it works by just reading the yarn.lock file. See eg.
> 
> https://github.com/NixOS/nixpkgs/blob/d5d16930f3010c1ceeb85270c62cd3ccb00542b8/pkgs/tools/admin/synapse-admin/default.nix#L3

Ah yes this looks right. With more sleep I now know what is wrong.
