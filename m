From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python311: 3.11a2 -> 3.11a4
Date: Sun, 30 Jan 2022 21:33:00 +0000
Message-ID: <151713.c1025236090@nixpkgs.nixlore.dev>
In-Reply-To: <151713@nixpkgs.nixlore.dev>
References: <151713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151713#issuecomment-1025236090
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why, but bringing in `pkg-config` solves:
```
possibly undefined macro: dnl
```

However, bringing in `pkg-config` makes `autoconf-archive` needed ...
