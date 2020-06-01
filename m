From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.extensions.mysqlnd: Fix compression support
Date: Mon, 01 Jun 2020 06:25:08 +0000
Message-ID: <89266.c636637439@nixpkgs.nixlore.dev>
In-Reply-To: <89266@nixpkgs.nixlore.dev>
References: <89266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89266#issuecomment-636637439
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disabled the `zlib` extension, now in `mysqlnd` `Compression supported` does not change to `Compression - not supported`
I think there should be a dynamic check of the zlib extension.
