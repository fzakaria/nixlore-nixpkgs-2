From: "kravemir" <kravemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Won't boot when root on raid0 with `boot.initrd.systemd=true`
Date: Sat, 14 Jan 2023 10:53:14 +0000
Message-ID: <199551.c1382712623@nixpkgs.nixlore.dev>
In-Reply-To: <199551@nixpkgs.nixlore.dev>
References: <199551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199551#issuecomment-1382712623
X-GitHub-Login: kravemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My current workaround is using the /dev/disk/by-id/md-name-… links, which are already present in the initrd.

This gets more complex to configure with multiple mdadm RAIDs. I've described a workaround tutorial in a comment for a similar issue:

- https://github.com/NixOS/nixpkgs/issues/196800#issuecomment-1382712060
