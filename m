From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cdemu: missing Dbus service (regression)
Date: Sat, 07 Oct 2023 11:03:45 +0000
Message-ID: <154613.c1751682670@nixpkgs.nixlore.dev>
In-Reply-To: <154613@nixpkgs.nixlore.dev>
References: <154613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154613#issuecomment-1751682670
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. `lsmod` shows the module to be loaded, that's fine.

So the `groups` command already shows you as part of `cdrom` and also `/dev/vhba_ctl` is owned by group cdrom? And you still get permission denied?
