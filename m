From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Tue, 28 Jun 2022 09:21:46 +0000
Message-ID: <175919.c1168463603@nixpkgs.nixlore.dev>
In-Reply-To: <175919@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#issuecomment-1168463603
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse @SuperSandro2000 So, I think that might be it, or are there any more issues which need to be handled right away?

From my perspective it seems good to merge. I believe the config is now flexible enough, but could of course be further improved should the need arise.

Of borg fails atm on aarch64-darwin as pyopenssl is marked broken, but passes on all other platforms.
