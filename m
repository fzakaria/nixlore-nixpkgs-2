From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lua modules are broken
Date: Mon, 13 May 2024 00:55:05 +0000
Message-ID: <179180.c2106447253@nixpkgs.nixlore.dev>
In-Reply-To: <179180@nixpkgs.nixlore.dev>
References: <179180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179180#issuecomment-2106447253
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed on master. Tried both cjson and http:
```
$ nix-shell -p lua luaPackages.http

> ht = require'http.request'
> ht.new_from_uri("http://example.com")

```
