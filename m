From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-analyzer: 2021-08-09 -> 2021-08-16
Date: Mon, 16 Aug 2021 17:24:06 +0000
Message-ID: <134300.c899683540@nixpkgs.nixlore.dev>
In-Reply-To: <134300@nixpkgs.nixlore.dev>
References: <134300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134300#issuecomment-899683540
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't super clear.
Yes there won't be multiple versions of esbuild. The versions can be different therefore when building. There is a chance that it breaks, but I think it's fine to leave it like this until it does break. I don't have a better solution, i was just pointing out that since esbuild is pre 1.0, there could be breakage. I'm happy to address this when this happens.
