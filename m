From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wrappers: make mount have the +s bit.
Date: Sat, 15 Aug 2020 15:20:44 +0000
Message-ID: <95444.r467991563@nixpkgs.nixlore.dev>
In-Reply-To: <95444@nixpkgs.nixlore.dev>
References: <95444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95444#pullrequestreview-467991563
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`udisks` is proposed is an alternative tool to mount things in https://github.com/NixOS/nixpkgs/issues/9848, but it's more tailored towards allowing users to mount block devices ad-hoc (which aren't in `/etc/fstab` anyway).

There's still usecases for the `users` option in `/etc/fstab` (which requires the suid bit via the wrapper) - while it's not particularily nice, it's better than silently keeping things broken, so :+1: for me on this PR.

Reviewed-by: flokli <flokli@users.noreply.github.com>
