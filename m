From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/mtp: init
Date: Wed, 29 Dec 2021 11:56:15 +0000
Message-ID: <146084.c1002559183@nixpkgs.nixlore.dev>
In-Reply-To: <146084@nixpkgs.nixlore.dev>
References: <146084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146084#issuecomment-1002559183
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny 
> Trying to run the test but seems to fail, is this expected? Error message is `gio: gphoto2://[usb:001,002]/: volume doesn’t implement mount`

Please run this instead. I'm not sure if your branch is really up to date.

`nix build github:matthewcroughan/nixpkgs/473a571a8c99fb45d2e4ab41823a66287ff26161#nixosTests.mtp`

This will ensure you're using the same test as me. For me, the test passes.
