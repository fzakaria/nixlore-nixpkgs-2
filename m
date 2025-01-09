From: "zvictor" <zvictor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualisation.docker.rootless.daemon.settings is not working
Date: Thu, 09 Jan 2025 10:54:46 +0000
Message-ID: <258141.c2579831626@nixpkgs.nixlore.dev>
In-Reply-To: <258141@nixpkgs.nixlore.dev>
References: <258141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258141#issuecomment-2579831626
X-GitHub-Login: zvictor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A change in `virtualisation.docker.rootless.daemon.settings` should indeed trigger `systemctl --user restart docker.service`.
Thus, this issue should be reopened.
