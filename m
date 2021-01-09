From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.32.0 -> 1.32.1
Date: Sat, 09 Jan 2021 08:15:31 +0000
Message-ID: <108708.c757114800@nixpkgs.nixlore.dev>
In-Reply-To: <108708@nixpkgs.nixlore.dev>
References: <108708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108708#issuecomment-757114800
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't seem like there's consensus on it anyways

My impression is there is consensus on splitting the `name` into `pname` and `version`.

There are 2 'finer points' on which there might not be consensus, but neither of those apply here:
* there was an RFC discussing [automatically deriving the `name` from `pname` and `version`](https://github.com/NixOS/rfcs/pull/35). It seems that change was  [applied to nixpkgs before the RFC process had completed](https://github.com/NixOS/rfcs/pull/35#issuecomment-453093302)
* it's a bit unclear [how to pname/version packages for which multiple branches exist side-by-side, and how to pname/version packages for which upstream doesn't explicitly tag/release versions](https://github.com/NixOS/nixpkgs/pull/100833)
