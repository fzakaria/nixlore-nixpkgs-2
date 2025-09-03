From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: config.zswap
Date: Wed, 03 Sep 2025 02:00:23 +0000
Message-ID: <119244.c3247423613@nixpkgs.nixlore.dev>
In-Reply-To: <119244@nixpkgs.nixlore.dev>
References: <119244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119244#issuecomment-3247423613
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I proposed a generic method to set sysfs values a while ago at [#391329](https://github.com/NixOS/nixpkgs/pull/391329), but it may still need some feedback and refinement.

@illdefined it looks like your PR was recently merged 3 weeks ago, have you had any chance to revisit this afterwards?

- https://github.com/NixOS/nixpkgs/pull/391329

Per comments from @pigsinablanket and @ShamrockLee , it seems simple now. Would a module still be helpful at all?

> I tested enabling zswap with boot.kernel.sysfs.module.zswap.parameters.enabled = 1; and it worked and was persistent through a reboot.

- https://github.com/NixOS/nixpkgs/pull/391329#issuecomment-2835817431
