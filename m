From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3: fix overriding of interpreters, closes #163639
Date: Wed, 18 May 2022 15:10:53 +0000
Message-ID: <169475.c1130141149@nixpkgs.nixlore.dev>
In-Reply-To: <169475@nixpkgs.nixlore.dev>
References: <169475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169475#issuecomment-1130141149
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh my original problem was that when overriding python, the old packages were used from the original version.

I'm wondering maybe there is a bug in another place and the old behavior was just hiding it?

Alternatively, maybe overrides shouldn't be applied for the Build version? Although I'm less convinced of this one.
