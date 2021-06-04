From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xscreensaver 6.00 no longer shows the "New Login" button
Date: Fri, 04 Jun 2021 11:26:05 +0000
Message-ID: <125420.c854632475@nixpkgs.nixlore.dev>
In-Reply-To: <125420@nixpkgs.nixlore.dev>
References: <125420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125420#issuecomment-854632475
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It now autodetects the login manager at build time and presumably finds none…

What do you base this on?

The only upstream diff I could find is massive so it's hard to find the culprit in there: https://github.com/Zygo/xscreensaver/commit/a7be2fd2981da28322be0872b11e1059d6571e6d#diff-530fbc6b5b68181323187e3c46b37f107ea455d04fea2476924b3d456031bdefR1503-R1514
