From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cdemu: missing Dbus service (regression)
Date: Sun, 08 Oct 2023 15:44:09 +0000
Message-ID: <154613.c1752089787@nixpkgs.nixlore.dev>
In-Reply-To: <154613@nixpkgs.nixlore.dev>
References: <154613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154613#issuecomment-1752089787
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/dev/vhba_ctl` should be owned by group `cdrom` _and_ also have group permissions `rw`.
