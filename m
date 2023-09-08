From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igraph: use ctest and skip failing test on macOS
Date: Fri, 08 Sep 2023 05:19:59 +0000
Message-ID: <251849.c1711089830@nixpkgs.nixlore.dev>
In-Reply-To: <251849@nixpkgs.nixlore.dev>
References: <251849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251849#issuecomment-1711089830
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is all this machinery really worth it? Why not set
```
doCheck = !stdenv.isDarwin
```
until Apple fixes this?
