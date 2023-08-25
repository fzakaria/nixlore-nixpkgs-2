From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyerfa: Fix cross compilation
Date: Fri, 25 Aug 2023 15:09:24 +0000
Message-ID: <249111.c1693517838@nixpkgs.nixlore.dev>
In-Reply-To: <249111@nixpkgs.nixlore.dev>
References: <249111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249111#issuecomment-1693517838
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't conflict because `oldest-supported-numpy` is patched to allow newer versions of `numpy`. Adding `numpy` to the propagatedBuildInputs of `oldest-supported-numpy` is a good idea IMO! (It will likely at this point need to target the `staging` branch though at this point if it leads to many rebuilds, so maybe we can do both.)
