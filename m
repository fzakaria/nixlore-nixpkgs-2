From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/podman: refactor tests
Date: Mon, 13 Dec 2021 12:24:45 +0000
Message-ID: <150498.c992427216@nixpkgs.nixlore.dev>
In-Reply-To: <150498@nixpkgs.nixlore.dev>
References: <150498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150498#issuecomment-992427216
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why did ofborg try `podman.tests.default`?
The correct attribute is `podman.tests.podman.default`, although I suppose `podman.tests.nixos.default` might be nicer. Maybe ofborg was confused by the double occurrence of `podman` in the attr path? idk.
