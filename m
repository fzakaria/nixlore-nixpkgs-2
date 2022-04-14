From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: shellopts with execute + timeout
Date: Thu, 14 Apr 2022 10:10:15 +0000
Message-ID: <167838.c1098990908@nixpkgs.nixlore.dev>
In-Reply-To: <167838@nixpkgs.nixlore.dev>
References: <167838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167838#issuecomment-1098990908
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> gnome (aarch64-linux only)

This one reports going out of memory. Probably the VM's memory needs an increase. It'd make sense for ARM to trip first, as its code is a couple percent bigger. Other archs will follow it soon, if they don't already suffer from the same problem.

> ...

The installer tests have been flaky before. IIRC the USB tests suffer from a "hardware" issue in qemu. I'm not so sure about the other tests.

Perhaps you could link the logs and ask some of the test or package maintainers?
It's rather cumbersome to find logs for a single test with these commit statuses.
