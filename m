From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumake: unconditionally disable guileSupport on bootstrap
Date: Fri, 15 Jul 2022 01:54:23 +0000
Message-ID: <181536.r1039699347@nixpkgs.nixlore.dev>
In-Reply-To: <181536@nixpkgs.nixlore.dev>
References: <181536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181536#pullrequestreview-1039699347
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It fixed the problem:

```
[nix-shell:~/nixpkgs]$ ldd $(which make) | grep guile
        libguile-2.2.so.1 => /nix/store/i9gl0yd0cb43k9p26n255r96rr0s45q2-guile-2.2.7/lib/libguile-2.2.so.1 (0x00007fd2a2818000)
```

Reviewed-by: jiegec <jiegec@users.noreply.github.com>
