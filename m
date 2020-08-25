From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspectj: 1.5.2 -> 1.9.6
Date: Tue, 25 Aug 2020 08:51:26 +0000
Message-ID: <96209.r474271292@nixpkgs.nixlore.dev>
In-Reply-To: <96209@nixpkgs.nixlore.dev>
References: <96209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96209#pullrequestreview-474271292
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The version bump looks ok.

Result of `nixpkgs-review pr 96209` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:
- aspectj

Note though that this derivation needs work, because it is impure. E.g., it requires `/bin/sh` to be available.

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
