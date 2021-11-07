From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calls: 0.3.1 -> 41.1
Date: Sun, 07 Nov 2021 21:55:30 +0000
Message-ID: <136537.c962687208@nixpkgs.nixlore.dev>
In-Reply-To: <136537@nixpkgs.nixlore.dev>
References: <136537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136537#issuecomment-962687208
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't try on pinephone yet, but at least it builds and runs for x86-64.

My terminal is absolutely getting spammed with this message:

22:53:53.6067                dconf[147558]: WARNING: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

Not sure why that's happening, but maybe something needs to be done about that?


Edit: tried on my pinephone with https://github.com/NixOS/nixpkgs/pull/121345. It looks kinda weird, but it does run ok. Haven't tried actually calling (yet).
