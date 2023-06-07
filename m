From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: split mount, login and swap utils into their own outputs
Date: Wed, 07 Jun 2023 16:45:01 +0000
Message-ID: <236463.r1468161822@nixpkgs.nixlore.dev>
In-Reply-To: <236463@nixpkgs.nixlore.dev>
References: <236463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236463#pullrequestreview-1468161822
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I like it!

I guess systemd stage 1 does have this bit: https://github.com/NixOS/nixpkgs/blob/b313b308f8fecea00d23eefcba5acd30708cfdad/nixos/modules/system/boot/systemd/initrd.nix#L352-L354

But that *shouldn't* need updating, since that only copies the specific programs in already, and it does chase symlinks.

Reviewed-by: ElvishJerricco <ElvishJerricco@users.noreply.github.com>
