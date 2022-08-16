From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaynotificationcenter: compile schema
Date: Tue, 16 Aug 2022 14:39:37 +0000
Message-ID: <186965.c1216730877@nixpkgs.nixlore.dev>
In-Reply-To: <186965@nixpkgs.nixlore.dev>
References: <186965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186965#issuecomment-1216730877
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have any extra changes to do here.

1. Can't add tests without spawning a graphics session.

2. Running `build-aux/meson/postinstall.py` by hand would bring the same result as what is implemented right now, plus adding python as a dependency. We can postpone it for 0.6.4.
