From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't set NIX_LIB*_IN_SELF_RPATH by default
Date: Thu, 06 Apr 2023 06:01:34 +0000
Message-ID: <223861.c1498535089@nixpkgs.nixlore.dev>
In-Reply-To: <223861@nixpkgs.nixlore.dev>
References: <223861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223861#issuecomment-1498535089
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I personally use `config.contentAddressedByDefault = true;`

This is so cool; I really need to start doing it.

> but it does not change the size of the `RUNPATH` section (fills it with XXXX's if I remember correctly).

@eliasnaur I see [you noticed](https://github.com/NixOS/patchelf/issues/453#issuecomment-1490544856) the [problem](https://github.com/NixOS/patchelf/issues/453#issuecomment-1441195232) with that...
