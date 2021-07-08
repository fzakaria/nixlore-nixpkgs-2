From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mark wshowkeys as broken or drop
Date: Thu, 08 Jul 2021 16:47:21 +0000
Message-ID: <129362.c876590564@nixpkgs.nixlore.dev>
In-Reply-To: <129362@nixpkgs.nixlore.dev>
References: <129362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129362#issuecomment-876590564
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't find any active fork of the project to replace it so I'm in favor of dropping the package.

+1

> I don't know the procedure to drop a package though.

Not sure if we have an official procedure but in this case I'd use `meta.broken` first and then remove the package after a while (if no one complains). There's also `throw` but I don't think we need it here.

I've just opened #129670 for it.

> We will also need to update #57602

Done (although the package list is probably outdated anyway :o)
