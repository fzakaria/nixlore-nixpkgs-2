From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stage-1: Log to secondary consoles
Date: Fri, 14 May 2021 21:23:17 +0000
Message-ID: <123039.c841510846@nixpkgs.nixlore.dev>
In-Reply-To: <123039@nixpkgs.nixlore.dev>
References: <123039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123039#issuecomment-841510846
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While opening this PR, I realized that this probably doesn't cover input during stage-1. Only the last console= would be usable as an input in that case. This is important for boot.debug1* use cases, and also useful if only to answer r to reboot the machine.

It might be useful to print a message like `"This is <currentconsoledevice>, input is only accepted on <consoledevice>."`.

I'm anxious about merging this in before 21.05 branchoff so soon to cutoff, but would be +1 on the next release.
