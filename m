From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove -march=native
Date: Thu, 24 Nov 2022 15:03:15 +0000
Message-ID: <202687.c1326565376@nixpkgs.nixlore.dev>
In-Reply-To: <202687@nixpkgs.nixlore.dev>
References: <202687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202687#issuecomment-1326565376
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> -march=native breaks purity, so let's remove it.

Not only that, the generated code will expect everybody that downloads it from caches to have the same processor as the builder, we don't use server's CPUs, so probably it makes performance even worse.
