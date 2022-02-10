From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Fortran: disable stackprotector hardening on darwin aarch64
Date: Thu, 10 Feb 2022 17:38:57 +0000
Message-ID: <151983.c1035218092@nixpkgs.nixlore.dev>
In-Reply-To: <151983@nixpkgs.nixlore.dev>
References: <151983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151983#issuecomment-1035218092
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A recently-filed issue (#158730) pointed out that R is affected by this. We'll probably work around the problem, unless this is close to being merged. Fixing this the proper way (as in this PR) would be much appreciated, though.
