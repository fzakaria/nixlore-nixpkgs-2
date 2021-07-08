From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: regular segfaults
Date: Thu, 08 Jul 2021 12:05:32 +0000
Message-ID: <127413.c876382426@nixpkgs.nixlore.dev>
In-Reply-To: <127413@nixpkgs.nixlore.dev>
References: <127413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127413#issuecomment-876382426
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you considered filing an issue upstream?

I also thought about that while following this issue so here's my personal opinion (but consider this just an FYI and feel free to ignore it):
- I believe upstream bug reports are only useful if the bugs can be consistently reproduced/triggered (otherwise it's unlikely / more difficult that the maintainers can track it down). In the case of @Ma27 it unfortunately seems to happen irregularly/"randomly".
- An upstream bug report also requires a debug log, steps to reproduce the issue, one must not use proprietary drivers, etc.: https://github.com/swaywm/sway/blob/master/.github/ISSUE_TEMPLATE/bug_report.md
  - (And I believe there are additional requirements like reproducing with wlroots+sway `master` if the last stable release isn't that fresh anymore but currently it's likely still fine.)

However, it could be a good idea to ask on IRC (#sway on Libera Chat) what to do in this case / whether so submit a bug report.

@asymmetric in your case the crash seems very easy to reproduce so that looks like a good candidate for an upstream bug report. However, unfortunately the link cannot be shared, which is unfortunate (but privately sharing it with a Sway maintainer might be fine). Maybe there's an alternative link that could cause the same crash?
