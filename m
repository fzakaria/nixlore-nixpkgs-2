From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fs: fix tests on darwin
Date: Fri, 25 Sep 2020 23:02:41 +0000
Message-ID: <98619.c699203282@nixpkgs.nixlore.dev>
In-Reply-To: <98619@nixpkgs.nixlore.dev>
References: <98619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98619#issuecomment-699203282
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle you should be able to see that "builder for '......drv' failed" if you pass the drv path to `nix log` it will show you the build logs.

unless you're running these on a remote machine, then that's a little more complicated, but do-able
