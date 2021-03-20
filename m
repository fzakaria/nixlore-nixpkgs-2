From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.niv: Try to fix build
Date: Sat, 20 Mar 2021 12:09:28 +0000
Message-ID: <117023.c803299172@nixpkgs.nixlore.dev>
In-Reply-To: <117023@nixpkgs.nixlore.dev>
References: <117023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117023#issuecomment-803299172
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Yeah, that makes sense. It’s just that I have never witnessed a problem like this before. Normally we get the error about incompatible versions it does not silently choose the "wrong" one.
> 
> Normally Haskell packages have pretty strict PVP-based upper bounds which leads to the whole mess that we can often unbreak a build by jailbreaking, but `niv` has no upper bound which in this case lets `./Setup configure` choose 0.16 without creating an incompatibility with anything.

Aaaaah, that makes so much sense.
