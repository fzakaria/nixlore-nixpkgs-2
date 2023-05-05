From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.scipy can't be build with other blasProvider than openBlas
Date: Fri, 05 May 2023 15:19:44 +0000
Message-ID: <206866.c1536416167@nixpkgs.nixlore.dev>
In-Reply-To: <206866@nixpkgs.nixlore.dev>
References: <206866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206866#issuecomment-1536416167
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh `-Dblas=${blas.implementation}` didn't work for me, because `implementation` evaluates into `"mkl"` and there's no `mkl.pc` afaiu. Using the aforementioned `cblas` and `lapacke` works, as well as targets like `mkl-dynamic-ilp64-gomp`
