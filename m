From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zbackup: fix
Date: Sun, 24 Oct 2021 19:07:14 +0000
Message-ID: <142160.c950377620@nixpkgs.nixlore.dev>
In-Reply-To: <142160@nixpkgs.nixlore.dev>
References: <142160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142160#issuecomment-950377620
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, sadly, it doesn't... there's https://github.com/zbackup/zbackup/commit/2b43de6b78594808c1a763d518770deba0c5af45 which is on master but not in the released version and which that patch requires.

I've switched to using an abbreviated version of that patch that does apply cleanly.
