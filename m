From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages: add @swc in separate directory
Date: Tue, 16 Feb 2021 18:22:43 +0000
Message-ID: <113294.c780028987@nixpkgs.nixlore.dev>
In-Reply-To: <113294@nixpkgs.nixlore.dev>
References: <113294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113294#issuecomment-780028987
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think the two packages you picked luckily don't have many dependencies. On the average web project I saw something like 10000 lines of generated nix expression just to build a few javascript/css assets. I don't think it is feasible to do this for all packages in nodePackages without having a huge amount of generated duplicated expression.
