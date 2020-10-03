From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] volctl: 0.6.3 -> 0.8.0
Date: Sat, 03 Oct 2020 17:23:21 +0000
Message-ID: <99410.c703136425@nixpkgs.nixlore.dev>
In-Reply-To: <99410@nixpkgs.nixlore.dev>
References: <99410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99410#issuecomment-703136425
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following python modules (new dependencies) should be added to the python path:
-  `click`
-  `pycairo`
-  `pyyaml`

Also explicitly use `python3Packages`, as it is not compatible with Pyton 2 anymore.
