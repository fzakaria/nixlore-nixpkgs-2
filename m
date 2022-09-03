From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nspawn containers: doc recommends option (wantedBy) that doesn't work
Date: Sat, 03 Sep 2022 13:20:34 +0000
Message-ID: <189499.c1236119415@nixpkgs.nixlore.dev>
In-Reply-To: <189499@nixpkgs.nixlore.dev>
References: <189499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189499#issuecomment-1236119415
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have written a NixOS test, which shows and tests an autostart for nspawn containers in
https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/systemd-machinectl.nix#L40

You tried to define a systemd nspawn file with wantedBy, which is for my understanding not conform to systemd. A nspawn file configures the nspawn container, a nspawn service does the runtime handling.
