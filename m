From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: 3002 -> 3002.1
Date: Wed, 04 Nov 2020 01:05:27 +0000
Message-ID: <102643.c721455344@nixpkgs.nixlore.dev>
In-Reply-To: <102643@nixpkgs.nixlore.dev>
References: <102643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102643#issuecomment-721455344
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102643` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- pepper

  1 package failed to build:

- salt
```
ERROR: Could not find a version that satisfies the requirement pyobjc-framework-pushkit==6.2.2 (from salt==3002.1) (from versions: none)
ERROR: No matching distribution found for pyobjc-framework-pushkit==6.2.2 (from salt==3002.1)
```
Can be fixed with #102306
