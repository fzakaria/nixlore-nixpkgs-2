From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbmuxd2: init at unstable-2022-02-07
Date: Tue, 06 Dec 2022 09:52:25 +0000
Message-ID: <204644.c1339054418@nixpkgs.nixlore.dev>
In-Reply-To: <204644@nixpkgs.nixlore.dev>
References: <204644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204644#issuecomment-1339054418
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you give some context for why there's two versions of usbmuxd and why we need each?

Thank you for asking. The `usbmuxd` project seems a bit outdated and discontinued and I'm having some issues using it (have to restart the service several times before pairing and tethering is possible with my iPhone). These seem to be known issues which haven't been fixed yet.
There are third party projects like https://github.com/palera1n/palera1n which recommend using `usbmuxd2` in favor of `usbmuxd` because of these issues.
I'm going to check it if it is working better for me and might want to push it into nixpkgs.
