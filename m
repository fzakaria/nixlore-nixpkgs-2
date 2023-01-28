From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uasm: 2.55 -> 2.56.2
Date: Sat, 28 Jan 2023 17:56:53 +0000
Message-ID: <209479.c1407451846@nixpkgs.nixlore.dev>
In-Reply-To: <209479@nixpkgs.nixlore.dev>
References: <209479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209479#issuecomment-1407451846
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this breaks the `_7zz` build now:
```
Fatal error A1106: Cannot open file: "b/g_x64/LzmaDecOpt.o" [ENOENT]
```
Result of `nixpkgs-review pr 209479` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- _7zz

  1 package built:

- uasm
