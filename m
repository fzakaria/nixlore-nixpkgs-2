From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: update recommended gzip settings
Date: Mon, 30 Jan 2023 20:08:26 +0000
Message-ID: <187994.c1409262427@nixpkgs.nixlore.dev>
In-Reply-To: <187994@nixpkgs.nixlore.dev>
References: <187994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187994#issuecomment-1409262427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then `brotli_buffers` parameter should also be removed?

According to the readme:
```
brotli_buffers

    syntax: brotli_buffers <number> <size>
    default: 32 4k|16 8k
    context: http, server, location

Deprecated, ignored.
```
so yes
