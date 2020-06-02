From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.extensions.mysqlnd: Fix compression support
Date: Tue, 02 Jun 2020 07:22:09 +0000
Message-ID: <89266.c637344114@nixpkgs.nixlore.dev>
In-Reply-To: <89266@nixpkgs.nixlore.dev>
References: <89266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89266#issuecomment-637344114
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Oh, maybe it should. That's not how they set it in the `zlib` module (they use `AC_DEFINE(HAVE_ZLIB,1,[ ])` there), so I figured that's what they would have done here too; or just remove `HAVE_ZLIB`, since it's explicitly checked for anyway :)
