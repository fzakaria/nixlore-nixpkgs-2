From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jc: 1.11.2 -> 1.11.6
Date: Tue, 16 Jun 2020 06:11:31 +0000
Message-ID: <90571.c644553101@nixpkgs.nixlore.dev>
In-Reply-To: <90571@nixpkgs.nixlore.dev>
References: <90571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90571#issuecomment-644553101
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have built and tested this program, and it appears to work:

```
$ free | $(nix-build --no-link -A jc https://github.com/r-ryantm/nixpkgs/archive/9130ec5be1dc37f9c7c2fd3af6f7cb0f9fa641eb.tar.gz)/bin/jc --free
[{"type": "Mem", "total": 16040292, "used": 7656204, "free": 4011456, "shared": 641244, "buff_cache": 4372632, "available": 7399688}, {"type": "Swap", "total": 25165820, "used": 248516, "free": 24917304}]
```
