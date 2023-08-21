From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chickenPackages: turn into scope, update
Date: Mon, 21 Aug 2023 15:11:43 +0000
Message-ID: <249982.c1686518836@nixpkgs.nixlore.dev>
In-Reply-To: <249982@nixpkgs.nixlore.dev>
References: <249982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249982#issuecomment-1686518836
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I was able to fix it quickly. Now it should be better and you can check for yourself:

```sh
$ nix-env -f https://github.com/NixOS/nixpkgs/archive/pull/249982/head.tar.gz -qa -A chickenPackages_5
```
