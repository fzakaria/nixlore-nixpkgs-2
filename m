From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Sun, 25 Jul 2021 01:34:48 +0000
Message-ID: <130380.c886133593@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-886133593
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to enable fwupd and it works now. I remember it was broken 3 years ago.

So we can add

`services.fwupd.enable = mkDefault true;`

to https://github.com/NixOS/nixpkgs/blob/5a69fae528b931ecfce24e31d12b869dc8b2d81c/nixos/modules/services/x11/desktop-managers/pantheon.nix#L130

![Screenshot from 2021-07-25 02-59-46](https://user-images.githubusercontent.com/91113/126884854-a2e3d010-8791-4651-be71-52429ae8c028.png)
