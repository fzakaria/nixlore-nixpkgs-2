From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyclip: init at 0.5.4
Date: Mon, 01 Nov 2021 12:11:26 +0000
Message-ID: <144031.c956181095@nixpkgs.nixlore.dev>
In-Reply-To: <144031@nixpkgs.nixlore.dev>
References: <144031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144031#issuecomment-956181095
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pasteboard` could be a `propagatedBuildInputs` for [darwin](https://github.com/spyoungtech/pyclip/blob/main/setup.py#L24).

Sorry, I'd rather not package pasteboard right now. I'm packaging pyclip because it's an optional dependency of waydroid.
