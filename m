From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When reconnecting Thunderbolt dock, I get a kernel stacktrace in the logs
Date: Fri, 18 Nov 2022 10:30:47 +0000
Message-ID: <201661.c1319816376@nixpkgs.nixlore.dev>
In-Reply-To: <201661@nixpkgs.nixlore.dev>
References: <201661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201661#issuecomment-1319816376
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a kernel bug, most likely unrelated to NixOS:
https://bugs.archlinux.org/task/73413
https://retrace.fedoraproject.org/faf/problems/512292/

Also you have pinged all of the ZFS maintainers instead of the kernel maintainers.
