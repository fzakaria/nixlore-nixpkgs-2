From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't compile aarch64 images on x86_64 with qemu aarch64 binfmt and flake master
Date: Fri, 22 Jan 2021 21:45:16 +0000
Message-ID: <110540.c765702431@nixpkgs.nixlore.dev>
In-Reply-To: <110540@nixpkgs.nixlore.dev>
References: <110540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110540#issuecomment-765702431
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think https://github.com/NixOS/nixpkgs/commit/08135a3caa45ed8d278099b60d64bdaf6987d5b9 (https://github.com/NixOS/nixpkgs/pull/108072) broke it. @matthewbauer @SuperSandro2000 would that be a possibility/make sense to you? And how can this be fixed because I don't understand that code at all? samueldr told me on IRC that something like https://github.com/cleverca22/nixos-configs/blob/c2dbfcb4855dc50235a38a93a9907982149b5cc9/overlays/qemu/qemu/qemu-wrap.c and https://github.com/cleverca22/nixos-configs/blob/c2dbfcb4855dc50235a38a93a9907982149b5cc9/overlays/qemu/qemu/default.nix#L41 needs to be done but I don't think I'm able to implement that.
