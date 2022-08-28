From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qdrant: init at 0.9.1
Date: Sun, 28 Aug 2022 16:43:03 +0000
Message-ID: <188617.c1229504143@nixpkgs.nixlore.dev>
In-Reply-To: <188617@nixpkgs.nixlore.dev>
References: <188617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188617#issuecomment-1229504143
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
NIX_CFLAGS_COMPILE = lib.optional stdenv.cc.isClang "-faligned-allocation";
```

indeed solves the issue.
