From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hal-hardware-analyzer: 3.3.0 -> 4.2.0
Date: Sat, 26 Aug 2023 15:26:59 +0000
Message-ID: <251048.c1694385147@nixpkgs.nixlore.dev>
In-Reply-To: <251048@nixpkgs.nixlore.dev>
References: <251048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251048#issuecomment-1694385147
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking closer at the built result of this, the `graph_algorithms.so` plugin is broken because it doesn't link with igraph. Will have to dig deeper.

Edit: fixed.
