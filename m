From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsync: 2.3.1 -> 2.3.2
Date: Sun, 11 Apr 2021 11:39:27 +0000
Message-ID: <119125.c817293167@nixpkgs.nixlore.dev>
In-Reply-To: <119125@nixpkgs.nixlore.dev>
References: <119125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119125#issuecomment-817293167
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119125` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- dar

  5 packages built:

- burp
- duplicity
- duply
- librsync
- rdiff-backup

`dar` fails because `libthreadar` is broken on Darwin. (Also the case on Hydra trunk.)

Not sure if it's a problem that there is no maintainer listed for this package?
