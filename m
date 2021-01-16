From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] lvm2: 2.03.10 -> 2.03.11
Date: Sat, 16 Jan 2021 17:05:21 +0000
Message-ID: <109243.c761597963@nixpkgs.nixlore.dev>
In-Reply-To: <109243@nixpkgs.nixlore.dev>
References: <109243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109243#issuecomment-761597963
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

good question, I think my line of reasoning was, "if firefox builds, anything would build". but it is a dependency:

```
nix-store --query --requisites $(nix-instantiate -A firefox) | grep lvm2
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/gmdqchkhlil1d8jly9zpxirh16ddw7qz-lvm2-2.03.10.drv
```
