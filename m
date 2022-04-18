From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Mon, 18 Apr 2022 18:40:37 +0000
Message-ID: <161788.c1101646936@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1101646936
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Ideally that would be a lot better, but for calamares modules such as partitioning, elevated privileges are expected~~

Actually might be possible without, let me test some changes

Edit: So when running without root/pkexec, calamares fails to mount any partitions with `must be superuser to use mount`, it might be possible to modify/patch it to use a bunch of pkexec calls instead
