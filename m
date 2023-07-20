From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2c: 3.0 -> 3.1
Date: Thu, 20 Jul 2023 17:06:01 +0000
Message-ID: <244427.c1644283107@nixpkgs.nixlore.dev>
In-Reply-To: <244427@nixpkgs.nixlore.dev>
References: <244427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244427#issuecomment-1644283107
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would generally rely on upstream-generated lexers (`--disable-lexers`, default, built by it's own release) and upstream-generated parsers (`--disable-parsers`, default, uses fresh `bison`) as upstream suggests. Those are flags used mainly for development. /cc @skvadrik to keep me honest.
