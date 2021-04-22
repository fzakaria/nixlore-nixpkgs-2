From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseeffects: 5.0.2 -> 5.0.3
Date: Thu, 22 Apr 2021 18:16:45 +0000
Message-ID: <120236.c825078302@nixpkgs.nixlore.dev>
In-Reply-To: <120236@nixpkgs.nixlore.dev>
References: <120236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120236#issuecomment-825078302
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the versions in the commit message are switched.

Oops, I'll fix that before merging.

> Also should not we wait for reply to wwmm/pulseeffects#927 (comment)

I think not. That is an avoidable bug (unless people critically depend on the real-time functionality, and IIUC they can work around this by launching it as real-time themselves) and this release fixes other issues. So I think this version is overall the better choice.

> or the GTK4-based release?

I don't know how soon this is expected and I feel like it is better to sit on .3 in the meantime as mentioned above.
