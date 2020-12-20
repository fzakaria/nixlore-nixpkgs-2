From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] qutebrowser: 1.13.1 -> 1.14.1
Date: Sun, 20 Dec 2020 09:13:00 +0000
Message-ID: <107232.c748582369@nixpkgs.nixlore.dev>
In-Reply-To: <107232@nixpkgs.nixlore.dev>
References: <107232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107232#issuecomment-748582369
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But actually this rarely happens for qutebrowser specifically, so I would advise against using qutebrowser as an everyday browser on NixOS stable because of the security situation.

I don't really agree with this idea of stable. Especially since qutebrowser is trivial to backport, I don't see what's the point of keeping it outdated and advising against using it. Why not just mark it as broken or something, then?

> it's much more important to get qt5.qtwebengine 5.12.2

Yeah, but it shouldn't block qutebrowser from being updated, imho.

Anyway, I received the same criticism when I tried to backport qutebrowser before, but we didn't reach some kind of consensus so I just stopped opening backports PR.
