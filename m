From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zfs: still pulls in zfsStable when enableUnstable
Date: Mon, 11 Jan 2021 08:55:22 +0000
Message-ID: <109001.c757748281@nixpkgs.nixlore.dev>
In-Reply-To: <109001@nixpkgs.nixlore.dev>
References: <109001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109001#issuecomment-757748281
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be solved by having an read-only option set by the zfs module similar to config.systemd.package and having this option beeing used in other modules i.e. libvirt and docker.
