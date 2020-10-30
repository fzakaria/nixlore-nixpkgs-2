From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC with -r fails on gcc 8 and earlier
Date: Fri, 30 Oct 2020 04:20:32 +0000
Message-ID: <101956.c719162183@nixpkgs.nixlore.dev>
In-Reply-To: <101956@nixpkgs.nixlore.dev>
References: <101956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101956#issuecomment-719162183
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there some equivalent derivation that yields a `libgcc_s.a`?

You might be able to get it from `gcc.override { enableShared = false; }`
