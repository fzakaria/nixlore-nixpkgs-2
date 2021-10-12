From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: disable DEBUG_INFO_BTF by default
Date: Tue, 12 Oct 2021 12:36:36 +0000
Message-ID: <141284.c940972293@nixpkgs.nixlore.dev>
In-Reply-To: <141284@nixpkgs.nixlore.dev>
References: <141284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141284#issuecomment-940972293
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CONFIG_DEBUG_INFO_BTF_MODULES

You need to drop the `CONFIG_` prefix. We have this option enabled:

```
$ zgrep CONFIG_DEBUG_INFO_BTF_MODULES /proc/config.gz
CONFIG_DEBUG_INFO_BTF_MODULES=y
```
