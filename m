From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iproute2: Dont hardcode gcc
Date: Mon, 11 Sep 2023 22:27:46 +0000
Message-ID: <252682.c1714669035@nixpkgs.nixlore.dev>
In-Reply-To: <252682@nixpkgs.nixlore.dev>
References: <252682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252682#issuecomment-1714669035
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
CC ?= aarch64-unknown-linux-gnu-gcc
HOSTCC ?= $(CC)
```
I do wonder how it used to know to use the cross compiler
