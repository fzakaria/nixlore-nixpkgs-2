From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium's crashpad-handler returns `--database is required` if `XDG_CONFIG_HOME` is not writable
Date: Thu, 05 Aug 2021 18:35:52 +0000
Message-ID: <132702.c893690615@nixpkgs.nixlore.dev>
In-Reply-To: <132702@nixpkgs.nixlore.dev>
References: <132702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132702#issuecomment-893690615
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (at least via SSH it causes a core dump while it normally just prints [6083:6083:0805/111405.090644:ERROR:browser_main_loop.cc(1386)] Unable to open X display.).

Is the user you've used allowed to start X applications? I did `xhost +` (IIRC) on the Hetzner VM I used for testing this to get rid of this problem.
