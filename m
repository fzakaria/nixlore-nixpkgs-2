From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 'want', don't 'require', systemd-udev-settle
Date: Fri, 28 Jul 2023 20:47:36 +0000
Message-ID: <245837.c1656319501@nixpkgs.nixlore.dev>
In-Reply-To: <245837@nixpkgs.nixlore.dev>
References: <245837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245837#issuecomment-1656319501
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> More discussion in https://github.com/NixOS/nixpkgs/pull/224737 (mostly)

I think this is a typo and was supposed to be #244737.

> @someplaceguy can you confirm that this fixes #244737 and #245089?

I can confirm that this fixes #244737 for me: since I've applied this fix, all 5 subsequent boots have succeeded, whereas before they would always fail with either #244737 or #245089.

I can't 100% confirm that this fixes #245089 because that issue only happened about once in 10 boots for me, but I'm almost sure that it does because the underlying problem / root cause seems to be the same (which this PR should fix).

In any case, I definitely think this should be merged. If the problem returns I'll be happy to reopen that issue.
