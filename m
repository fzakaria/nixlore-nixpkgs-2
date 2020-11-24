From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.b2sdk: 1.1.4 -> 1.2.0
Date: Tue, 24 Nov 2020 20:52:33 +0000
Message-ID: <103312.c733226880@nixpkgs.nixlore.dev>
In-Reply-To: <103312@nixpkgs.nixlore.dev>
References: <103312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103312#issuecomment-733226880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 103312` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- backblaze-b2

  4 packages built:

- duplicity
- duply
- python37Packages.b2sdk
- python38Packages.b2sdk

backblaze-b2
```
ERROR: Could not find a version that satisfies the requirement b2sdk<1.2.0,>=1.1.4 (from b2==2.0.2) (from versions: none)
  ERROR: No matching distribution found for b2sdk<1.2.0,>=1.1.4 (from b2==2.0.2)
```
