From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libobjc2: unmark aarch64 as bad platform
Date: Sun, 27 Sep 2020 09:14:49 +0000
Message-ID: <98855.r497066015@nixpkgs.nixlore.dev>
In-Reply-To: <98855@nixpkgs.nixlore.dev>
References: <98855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98855#pullrequestreview-497066015
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems like we can currently not rely on ofborg for AArch64 builds. Confirmed to work locally:

```
❯ nix-build default.nix --argstr system aarch64-linux -A gnustep.base          
[...]
/nix/store/8i7xf9r4dsi2494kjszvll526cayylli-gnustep-base-1.27.0
```

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
