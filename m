From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nim2: init 2.0.0
Date: Tue, 08 Aug 2023 11:39:27 +0000
Message-ID: <246800.c1669451317@nixpkgs.nixlore.dev>
In-Reply-To: <246800@nixpkgs.nixlore.dev>
References: <246800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246800#issuecomment-1669451317
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

spry 0.9.0 fails to build due to:
```
/nix/store/j4kxh4xxlb58dwl99qippw9mwdp5dx1w-snappy-0.1.0/snappy.nim(482, 3) Error: undeclared identifier: 'shallowCopy'
```
