From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] qutebrowser: 1.13.1 -> 1.14.1
Date: Sun, 20 Dec 2020 12:05:46 +0000
Message-ID: <107232.c748599077@nixpkgs.nixlore.dev>
In-Reply-To: <107232@nixpkgs.nixlore.dev>
References: <107232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107232#issuecomment-748599077
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really agree with this idea of stable. Especially since qutebrowser is trivial to backport, I don't see what's the point of keeping it outdated and advising against using it. Why not just mark it as broken or something, then?

I am not advising against using the qutebrowser package because it is outdated, but because qtwebengine is outdated on stable. The best solution in my opinion would be to regularly backport security fixes of qtwebengine to stable and recommend people who want a stable experience to use qutebrowser+qtwebengine from the stable branch, which doesn't receive any new feature updates and thus is less likely to break.
