From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emu2: init at unstable-2020-06-04
Date: Fri, 03 Jul 2020 19:13:41 +0000
Message-ID: <91193.r442539714@nixpkgs.nixlore.dev>
In-Reply-To: <91193@nixpkgs.nixlore.dev>
References: <91193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91193#pullrequestreview-442539714
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Result of `nixpkgs-review pr 91193` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:
- emu2

Binary runs as expected.

For a future update, you may want to check if Darwin works as well. It seems that upstream made some changes to accommodate Darwin:

https://github.com/dmsc/emu2/pull/4

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
