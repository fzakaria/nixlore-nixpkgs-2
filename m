From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: picom fails to start
Date: Wed, 25 May 2022 10:00:37 +0000
Message-ID: <136969.c1137043541@nixpkgs.nixlore.dev>
In-Reply-To: <136969@nixpkgs.nixlore.dev>
References: <136969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136969#issuecomment-1137043541
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point. That's pretty much what was going on in my config. I had an overlay that replaced the 21.11 picom with unstable picom. Got rid of that (i.e. downgraded to 8.x) and it's all working again.

Not sure if 9.x is generally broken on NixOS or whether it was specific to my config. Guess I'll find out soon when 22.05 gets released.
