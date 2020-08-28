From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld doesn't find libevent
Date: Fri, 28 Aug 2020 22:15:56 +0000
Message-ID: <96356.c683169541@nixpkgs.nixlore.dev>
In-Reply-To: <96356@nixpkgs.nixlore.dev>
References: <96356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96356#issuecomment-683169541
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For just building?
```
nix-shell -p dep1 dep2 ...
make
```

for installing, I would look at https://www.youtube.com/watch?v=LiEqN8r-BRw where I package a small c application locally
