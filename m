From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.extensions.mysqlnd: Fix compression support
Date: Tue, 02 Jun 2020 17:24:57 +0000
Message-ID: <89266.c637694448@nixpkgs.nixlore.dev>
In-Reply-To: <89266@nixpkgs.nixlore.dev>
References: <89266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89266#issuecomment-637694448
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking with `configureFlags = [ "--disable-mysqlnd-compression-support" ];`
```
checking whether to enable mysqlnd... yes, shared
checking whether to disable compressed protocol support in mysqlnd... no
```
Default enable compression support.
