From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene: fix darwin build
Date: Sat, 13 Nov 2021 07:21:24 +0000
Message-ID: <145493.r805346982@nixpkgs.nixlore.dev>
In-Reply-To: <145493@nixpkgs.nixlore.dev>
References: <145493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145493#pullrequestreview-805346982
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, I can see in https://github.com/ebassi/graphene/blob/1.10.6/tests/meson.build#L66 that `introspection.py` is indeed only on Linux.

Tested locally on `aarch64-darwin`.

Reviewed-by: uri-canva <uri-canva@users.noreply.github.com>
