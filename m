From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conserver: init at 8.2.7
Date: Fri, 22 Jul 2022 06:46:27 +0000
Message-ID: <181543.c1192241800@nixpkgs.nixlore.dev>
In-Reply-To: <181543@nixpkgs.nixlore.dev>
References: <181543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181543#issuecomment-1192241800
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When trying the test config on darwin I get ERROR: Master(): can't write pid to /var/run/conserver.pid: Permission denied, which could be related to test failures too.

Could be. I also think this could also be darwins restrictions to daemons that need to elevate to `sudo`

I didnt see any errors about being unable to write the pid while on linux: https://github.com/NixOS/nixpkgs/pull/181543#issuecomment-1186350878 (toward the bottom) unless that error was gobbled up by a subshell, redirect or something similar
