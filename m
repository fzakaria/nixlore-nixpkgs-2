From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: translate manpages to mdoc
Date: Sun, 29 Jan 2023 16:54:26 +0000
Message-ID: <213256.c1407714708@nixpkgs.nixlore.dev>
In-Reply-To: <213256@nixpkgs.nixlore.dev>
References: <213256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213256#issuecomment-1407714708
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I don't know how they do it.

we've looked through their information, and they don't start at docbook—they start from troff! after having previously gone from troff through docbook to html! :flushed: i'm actually kind of surprised that a toolchain this convoluted gets anything presentable out of nixos manpages at all. writing mdoc directly is likely to improve what mankier does since it'll have more semantic markup to work with, and the same probably goes for most other online manpage browsers.
