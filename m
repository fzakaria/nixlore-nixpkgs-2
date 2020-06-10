From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: rename 1000101 to b1000101
Date: Wed, 10 Jun 2020 13:06:45 +0000
Message-ID: <90029.c641993715@nixpkgs.nixlore.dev>
In-Reply-To: <90029@nixpkgs.nixlore.dev>
References: <90029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90029#issuecomment-641993715
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternately, we could explicitly use `maintainers."1000101"`.

It also feels like a good reason to support attrsets in `meta.maintainers` so that we can do `meta.maintainers = { inherit (lib.maintainers) "1000101"; };`.
