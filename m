From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.05] nextcloud25: init (non-breaking)
Date: Wed, 02 Nov 2022 08:42:57 +0000
Message-ID: <197514.c1299840608@nixpkgs.nixlore.dev>
In-Reply-To: <197514@nixpkgs.nixlore.dev>
References: <197514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197514#issuecomment-1299840608
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which is a bit misleading

What exactly is misleading? The full warning gives way more context than just the sentence you quoted.

> Should I change to nextcloud25 right now, or is it better to wait?

That's up to you. We only ship supported Nextcloud majors. In case the warning isn't sufficient, there's more context in the documented in the manual: https://nixos.org/manual/nixos/stable/index.html#module-services-nextcloud-pitfalls-during-upgrade

> Did the problem arise because the transition to nc25 was incomplete?

What? Which problem?

Nothing is incomplete here: the thing is - as mentioned in the *full* warning - you cannot upgrade across multiple Nextcloud versions (i.e. when doing 23 -> 25, you need to install 24 first).
