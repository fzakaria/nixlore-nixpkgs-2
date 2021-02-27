From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Enable CONFIG_UNICODE to support casefolding
Date: Sat, 27 Feb 2021 16:12:35 +0000
Message-ID: <111163.c787096259@nixpkgs.nixlore.dev>
In-Reply-To: <111163@nixpkgs.nixlore.dev>
References: <111163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111163#issuecomment-787096259
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been sailing nixos with a custom linux kernel build that enables that config with zero issues for the past month or so (I'm using it to store windows headers in a case-insensitive folder to facilitate cross-compilation). 

Ubuntu has this flag enabled: https://git.launchpad.net/~ubuntu-kernel/ubuntu/+source/linux/+git/groovy/tree/debian.master/config/config.common.ubuntu#n10682

So does fedora: https://src.fedoraproject.org/rpms/kernel/blob/rawhide/f/kernel-x86_64-fedora.config#_6756
