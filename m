From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyxbe: init at 0.0.2, python3Packages.angr: init at 9.0.5739
Date: Fri, 26 Mar 2021 17:06:41 +0000
Message-ID: <112434.c808377202@nixpkgs.nixlore.dev>
In-Reply-To: <112434@nixpkgs.nixlore.dev>
References: <112434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112434#issuecomment-808377202
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should use ${stdenv.cc.targetPrefix}.

> ```
>   postPatch = ''
>     substituteInPlace pyvex_c/Makefile --replace "CC=${stdenv.cc.targetPrefix}gcc" "CC=${stdenv.cc.targetPrefix}cc"
>   '';
> ```
