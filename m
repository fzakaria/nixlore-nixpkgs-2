From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: pull OOMPolicy patches for sessions
Date: Sat, 14 Jan 2023 20:23:25 +0000
Message-ID: <210687.c1382908171@nixpkgs.nixlore.dev>
In-Reply-To: <210687@nixpkgs.nixlore.dev>
References: <210687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210687#issuecomment-1382908171
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, thanks for clarifying. Maybe add this context to the backport request for systemd-stable.

Considering NixOS only has 252 on the unstable channel, and it's not a regression in the stable release, there's no immediate rush. I still think it's a good candidate for a upstream systemd-stable backport.

Too bad the original issue reporter [made no friends with upstream due to using bad language](https://github.com/systemd/systemd/issues/25376#issuecomment-1325435228), but I don't think this is a reason for simply not backporting to systemd-stable.
