From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Out of memory when building options-docbook.xml, needed for nixos-help and nixos-manpages
Date: Fri, 31 Dec 2021 17:09:17 +0000
Message-ID: <152853.c1003420001@nixpkgs.nixlore.dev>
In-Reply-To: <152853@nixpkgs.nixlore.dev>
References: <152853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152853#issuecomment-1003420001
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any way to avoid building the nixos-help and nixos-manpages ?

you can set `documentation.nixos.enable = false` and neither will get built, but nixos-rebuild does still need a good bit of memory to run. you may have to configure some kind of swap, depending on how large your config is.
