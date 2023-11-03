From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add postResumeCommands option
Date: Fri, 03 Nov 2023 02:48:37 +0000
Message-ID: <240651.r1711763575@nixpkgs.nixlore.dev>
In-Reply-To: <240651@nixpkgs.nixlore.dev>
References: <240651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240651#pullrequestreview-1711763575
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This should be added to the list of options that are asserted to be unset for systemd-initrd:

https://github.com/NixOS/nixpkgs/blob/4285a2a67daf39e63d9564a47773a1c2081c36a8/nixos/modules/system/boot/systemd/initrd.nix#L347-L366
