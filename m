From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: skip failing test
Date: Mon, 08 Nov 2021 19:21:00 +0000
Message-ID: <145097.c963494917@nixpkgs.nixlore.dev>
In-Reply-To: <145097@nixpkgs.nixlore.dev>
References: <145097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145097#issuecomment-963494917
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably correct there since the builders are running ZFS. I'm actually trying to re-enable some tests where I can't see why they are disabled in #144061.
You could move it down into a platform-specific block but from what you told here it seems like it's unrelated to a specific platform.
