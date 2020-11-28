From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchhg just started failed with SSL errors?
Date: Sat, 28 Nov 2020 06:12:25 +0000
Message-ID: <105202.c735045495@nixpkgs.nixlore.dev>
In-Reply-To: <105202@nixpkgs.nixlore.dev>
References: <105202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105202#issuecomment-735045495
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This repro'd in my CI environment. https://builds.sr.ht/~colemickens/job/353789

This is for `nixpkgs-wayland`. Another project, `wofi`, is also hosted on `hg.sr.ht`. It had an update 2 weeks ago that was driven by CI, and passed: https://github.com/colemickens/nixpkgs-wayland/commit/77d467d72098117d0952e4730e9f2b4071527687.

Possibly implying that whatever "broke" changed in the last couple of weeks.
