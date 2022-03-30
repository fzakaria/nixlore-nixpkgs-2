From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia udev process fails
Date: Wed, 30 Mar 2022 12:58:47 +0000
Message-ID: <165719.c1083109247@nixpkgs.nixlore.dev>
In-Reply-To: <165719@nixpkgs.nixlore.dev>
References: <165719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165719#issuecomment-1083109247
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issues here.
Every time I plug / unplug DP port, It appears and crash my GDM.

I found this line in hardware - nvidia NixOS module:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/video/nvidia.nix#L365=
