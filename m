From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 5.19 -> 6.0
Date: Mon, 10 Oct 2022 17:46:47 +0000
Message-ID: <194199.c1273639603@nixpkgs.nixlore.dev>
In-Reply-To: <194199@nixpkgs.nixlore.dev>
References: <194199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194199#issuecomment-1273639603
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`postfix` regressed:

```
ATTENTION:
ATTENTION: Unknown system type: Linux 6.0.0
ATTENTION:
```

Proposed fix as https://github.com/NixOS/nixpkgs/pull/195394
