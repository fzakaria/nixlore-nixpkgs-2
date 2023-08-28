From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.flet: fix out of the box experience
Date: Mon, 28 Aug 2023 03:12:51 +0000
Message-ID: <251877.c1694939681@nixpkgs.nixlore.dev>
In-Reply-To: <251877@nixpkgs.nixlore.dev>
References: <251877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251877#issuecomment-1694939681
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to test:

```
nix run github:lucasew/nixpkgs/fix-flet#python3Packages.flet --refresh -- /some/script.py
```

There are many examples here: https://github.com/flet-dev/examples

I still need to test if scripts with external modules works nice, like something with numpy idk.
