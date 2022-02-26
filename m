From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unrar: 6.1.4 -> 6.1.5
Date: Sat, 26 Feb 2022 10:33:42 +0000
Message-ID: <161900.r894396563@nixpkgs.nixlore.dev>
In-Reply-To: <161900@nixpkgs.nixlore.dev>
References: <161900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161900#pullrequestreview-894396563
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source are versioned v6.1.5 but once built the binary claims to be v6.11 beta 1

```session
$ /nix/store/010a7m6bqlfd1v658zgwq7nj4mw3a4im-unrar-6.1.5/bin/unrar t sample.rar 

UNRAR 6.11 beta 1 freeware      Copyright (c) 1993-2022 Alexander Roshal


Testing archive sample.rar
```

I'm not sure how (un)stable that is.
