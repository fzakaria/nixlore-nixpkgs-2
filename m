From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] hedgedoc: apply patch for CVE-2023-38487
Date: Mon, 31 Jul 2023 09:58:49 +0000
Message-ID: <246274.c1658056430@nixpkgs.nixlore.dev>
In-Reply-To: <246274@nixpkgs.nixlore.dev>
References: <246274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246274#issuecomment-1658056430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and changes to the user interface

I am not sure to which change you are referring.

> removing support for certain nodejs and yarn versions,

Yeah, because it was necessary to fix bugs in dependency resolution. I am sure they didn't take that decision lightly. 23.05 is on nodejs_18 and I already tested the update on a real deployment and it went smooth as butter.

I am the maintainer of hedgedoc and I am against doing such patchery since I can't test it and I don't expect upstream to provide any kind of help in case anything doesn't work.

I have created #246327 as an alternative to this and I kindly asking to not merge this PR.
