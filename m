From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: Stop disabling yama by default
Date: Thu, 21 Sep 2023 06:13:54 +0000
Message-ID: <256159.c1728917110@nixpkgs.nixlore.dev>
In-Reply-To: <256159@nixpkgs.nixlore.dev>
References: <256159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256159#issuecomment-1728917110
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 to hardening improvements, but looks like this PR might benefit from discussion from those with context on "ptrace_scope"-by-default: cc @abbradar @edolstra @aneeshusa .

As the PR notes in the release notes, this could be disruptive to debugging workflows.

> This has been part of the hardened configuration, but many other distros ship this for quite some time (Ubuntu for about ten years), so I'd say it might make sense to enable this per default.

Citation: https://wiki.ubuntu.com/Security/Features.
