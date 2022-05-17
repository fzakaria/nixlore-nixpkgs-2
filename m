From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: add `Type = "oneshot"` to generated backup service(s)
Date: Tue, 17 May 2022 22:20:39 +0000
Message-ID: <173410.c1129370999@nixpkgs.nixlore.dev>
In-Reply-To: <173410@nixpkgs.nixlore.dev>
References: <173410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173410#issuecomment-1129370999
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://www.freedesktop.org/software/systemd/man/systemd.service.html:

> the service manager will consider the unit up after the main process exits

That doesn't sound quite like what we want. It should be up while the backup is running.
