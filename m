From: "ivmai" <ivmai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boehmgc: 8.0.6 -> 8.2.2
Date: Mon, 19 Sep 2022 06:50:13 +0000
Message-ID: <189020.c1250632191@nixpkgs.nixlore.dev>
In-Reply-To: <189020@nixpkgs.nixlore.dev>
References: <189020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189020#issuecomment-1250632191
X-GitHub-Login: ivmai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Emulating dirty bits with mprotect/signals
> KERN_PROTECTION_FAILURE while world is stopped

Yes, it is a known issue in the upstream (https://github.com/ivmai/bdwgc/issues/178), first detected in 2017 (probably existed before).
Would be nice if someone fixes it.
