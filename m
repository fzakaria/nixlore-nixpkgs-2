From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: 3.6.13 -> 3.6.14, 3.7.10 -> 3.7.11, 3.8.10 -> 3.8.11, 3.9.5 -> 3.9.6
Date: Fri, 09 Jul 2021 22:05:04 +0000
Message-ID: <129797.c877480054@nixpkgs.nixlore.dev>
In-Reply-To: <129797@nixpkgs.nixlore.dev>
References: <129797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129797#issuecomment-877480054
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build python37.tests python38.tests python39.tests

```
❯ nix-build -A python36.tests
error: numpy-1.20.3 not supported for interpreter python3.6
```
