From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vala: work around clang 16 function pointer errors
Date: Wed, 01 May 2024 20:38:39 +0000
Message-ID: <252484.c2089095268@nixpkgs.nixlore.dev>
In-Reply-To: <252484@nixpkgs.nixlore.dev>
References: <252484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252484#issuecomment-2089095268
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to spam GIMP build with:

```
cc1: note: unrecognized command-line option '-Wno-incompatible-function-pointer-types' may have been intended to silence earlier diagnostics
```

Also, `-Wno-incompatible-function-pointer-types` is repeated 744 times in `NIX_CFLAGS_COMPILE`.
