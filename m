From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: condition mount-pstore.service on unmounted /sys/fs/pstore
Date: Tue, 25 May 2021 21:16:38 +0000
Message-ID: <123902.c848270120@nixpkgs.nixlore.dev>
In-Reply-To: <123902@nixpkgs.nixlore.dev>
References: <123902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123902#issuecomment-848270120
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That kernel does in fact not have the `pstore` module built.

> If the executable path is prefixed with "-", an exit code of the command normally considered a failure (i.e. non-zero exit status or abnormal exit due to signal) is recorded, but has no further effect and is considered equivalent to success.

> ExecStart=-/nix/store/3zkp71zhmdx4akmghd6nby1ibdy5sns5-kmod-27/sbin/modprobe -abq %I

Sooooo… I guess that doesn't work?
