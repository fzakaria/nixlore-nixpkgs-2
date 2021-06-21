From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: regular segfaults
Date: Mon, 21 Jun 2021 10:19:37 +0000
Message-ID: <127413.c864917060@nixpkgs.nixlore.dev>
In-Reply-To: <127413@nixpkgs.nixlore.dev>
References: <127413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127413#issuecomment-864917060
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you elaborate what's happening there and how to check that?

It would only be relevant if you start `swaylock` in a way it could crash Sway, your usage looks fine (and in hindsight it wouldn't've explained the crash anyway).

Unfortunately I'm out of ideas then :o I'm also using Linux 5.10 (i915 + iris). Not sure why this apparently only affects you (at least I'm not aware of any other NixOS users that experience crashes; at least that would also suggest that it's GPU/driver related).

It indeed looks like https://github.com/swaywm/wlroots/issues/2475 so it might be worth it to try out different kernel versions (but there's no guarantee that it'll help).
