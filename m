From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] displaylink: 5.3.1 -> 5.4.0 (+evdi)
Date: Sun, 18 Apr 2021 19:50:01 +0000
Message-ID: <119664.r638361857@nixpkgs.nixlore.dev>
In-Reply-To: <119664@nixpkgs.nixlore.dev>
References: <119664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119664#pullrequestreview-638361857
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like evdi has dropped support for `4.14` and `4.9`, please update the `broken` attribute

```
  broken = versionOlder kernel.version "4.19" || stdenv.isAarch64;
```
```
3 packages failed to build:
displaylink linuxPackages_4_14.evdi linuxPackages_4_9.evdi
```
