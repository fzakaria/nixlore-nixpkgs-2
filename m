From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.builder: Fix supported platforms
Date: Fri, 23 Dec 2022 19:41:25 +0000
Message-ID: <207459.c1364271238@nixpkgs.nixlore.dev>
In-Reply-To: <207459@nixpkgs.nixlore.dev>
References: <207459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207459#issuecomment-1364271238
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to mention that the way I tested this was:

```
$ nix eval .#darwin.builder.meta.platforms
[ "x86_64-darwin" "i686-darwin" "aarch64-darwin" "armv7a-darwin" ]
```
