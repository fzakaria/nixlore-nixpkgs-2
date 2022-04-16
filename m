From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixed `dm-haiku` and `flax` builds
Date: Sat, 16 Apr 2022 07:04:57 +0000
Message-ID: <168545.c1100591073@nixpkgs.nixlore.dev>
In-Reply-To: <168545@nixpkgs.nixlore.dev>
References: <168545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168545#issuecomment-1100591073
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the issues seem to be `AttributeError: module 'collections' has no attribute 'Iterable'` - which checks out as in Python 3.10 it was moved indeed (https://github.com/soravux/scoop/issues/94).

Looks like `dm-haiku` is just not yet adapted to work with Python 3.10?
