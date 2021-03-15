From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add uutils-coreutils stdenv
Date: Mon, 15 Mar 2021 03:32:33 +0000
Message-ID: <116274.c799065625@nixpkgs.nixlore.dev>
In-Reply-To: <116274@nixpkgs.nixlore.dev>
References: <116274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116274#issuecomment-799065625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it ...practical?
> Rust is funny, but `uutils-coreutils` is 80MB vs. 1.5MB of `coreutils`

The single binary is much smaller and when rust supports lining to shared find it will be reduced even further. https://github.com/uutils/coreutils/issues/747
