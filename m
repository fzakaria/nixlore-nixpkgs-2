From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: introduce option to control hibernation
Date: Thu, 05 May 2022 20:05:03 +0000
Message-ID: <171680.c1118997693@nixpkgs.nixlore.dev>
In-Reply-To: <171680@nixpkgs.nixlore.dev>
References: <171680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171680#issuecomment-1118997693
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I would like to message it to the user in some way besides the unofficial doc (https://nixos.wiki/wiki/NixOS_on_ZFS) any tip on how is welcome.

You could add a note to the docstring (`description`) of the `boot.zfs.enabled` option that will set the kernel parameter, and maybe even do the same with the options `config.boot.supportedFilesystems` and `config.boot.initrd.supportedFilesystems` that can enable that option.
