From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycapnp: fix by moving pkgconfig back to buildInputs
Date: Mon, 02 May 2022 14:26:45 +0000
Message-ID: <171139.c1114958976@nixpkgs.nixlore.dev>
In-Reply-To: <171139@nixpkgs.nixlore.dev>
References: <171139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171139#issuecomment-1114958976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As an aside, it's curious why this needs to be a buildInputs-- and
> cython doesn't-- but it does appear to be the case.

Both should be in nativeBuildInputs.
