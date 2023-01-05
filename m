From: "farcaller" <farcaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ticktick: init at 1.0.40
Date: Thu, 05 Jan 2023 19:02:03 +0000
Message-ID: <206518.r1237899161@nixpkgs.nixlore.dev>
In-Reply-To: <206518@nixpkgs.nixlore.dev>
References: <206518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206518#pullrequestreview-1237899161
X-GitHub-Login: farcaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it needs some deps specified to work proper:

```
$ ticktick
Fontconfig error: Cannot load default config file: No such file: (null)
Fontconfig error: Cannot load default config file: No such file: (null)
Trace/breakpoint trap
```
