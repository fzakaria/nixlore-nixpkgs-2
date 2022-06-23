From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix isabelle on darwin
Date: Thu, 23 Jun 2022 23:07:03 +0000
Message-ID: <178731.c1164996320@nixpkgs.nixlore.dev>
In-Reply-To: <178731@nixpkgs.nixlore.dev>
References: <178731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178731#issuecomment-1164996320
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master I also get the same error and:
```
# nix-instantiate . -A gcc49.cc
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/dnlpjry9kag02ypb4pbp05r3xdqh4ar5-gcc-4.9.4.drv
```
