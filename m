From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.extensions.mysqlnd: Fix compression support
Date: Mon, 01 Jun 2020 21:01:49 +0000
Message-ID: <89266.c637099753@nixpkgs.nixlore.dev>
In-Reply-To: <89266@nixpkgs.nixlore.dev>
References: <89266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89266#issuecomment-637099753
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Yes, that seems relevant - it just didn't go all the way, likely because it's not needed when building the extension as a part of PHP...

@Izorkin Well, the `mysqlnd` extension doesn't use the `zlib` extension, but links to `zlib` on its own, so that's expected behavior.
