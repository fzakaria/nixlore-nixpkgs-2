From: "dasisdormax" <dasisdormax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astc-encoder: 3.5 -> 3.6
Date: Mon, 11 Apr 2022 13:28:01 +0000
Message-ID: <168206.c1095052704@nixpkgs.nixlore.dev>
In-Reply-To: <168206@nixpkgs.nixlore.dev>
References: <168206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168206#issuecomment-1095052704
X-GitHub-Login: dasisdormax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed the package does not cross-compile for 32-bit targets. So I would like to remove them from the list from the supported platform.

```
broken = !gccStdenv.is64bit;
```

EDIT: #168278 contains that change
