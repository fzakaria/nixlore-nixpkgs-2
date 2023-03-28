From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] leanify: init at unstable-2022-12-04
Date: Tue, 28 Mar 2023 07:49:01 +0000
Message-ID: <223300.c1486377213@nixpkgs.nixlore.dev>
In-Reply-To: <223300@nixpkgs.nixlore.dev>
References: <223300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223300#issuecomment-1486377213
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Undefined symbols for architecture arm64:
  "_CPU_IsSupported_NEON", referenced from:
    _LzFindPrepare in LzFind.o
```

Looks like the object file containing `CPU_IsSupported_NEON` is not linked. This could be resolved by fixing the Makefile, but is there any chance of getting the fix upstream?
