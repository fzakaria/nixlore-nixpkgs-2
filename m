From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] util-linux: 2.38.1 -> 2.39, add darwin support
Date: Mon, 22 May 2023 20:06:09 +0000
Message-ID: <232713.c1557893409@nixpkgs.nixlore.dev>
In-Reply-To: <232713@nixpkgs.nixlore.dev>
References: <232713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232713#issuecomment-1557893409
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 17 packages marked as broken and skipped:
> 7 packages failed to build:
> 37 packages built:

This is the result of `nixpkgs-review` build from source to include https://github.com/Mic92/nixpkgs-review/commit/1e67afb01e3a16bba617c3bb14752797c730a450,

```
nixpkgs-review rev --remote https://github.com/eliasnaur/nixpkgs HEAD
```

where `eliasnaur/nixpkgs` has its `master` updated to contain your #233463, the removal of `util-linux` from pytorch.
