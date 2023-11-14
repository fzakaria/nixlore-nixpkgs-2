From: "colino17" <colino17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libedgetpu: package and provide nixos module
Date: Tue, 14 Nov 2023 15:38:17 +0000
Message-ID: <188719.c1810476433@nixpkgs.nixlore.dev>
In-Reply-To: <188719@nixpkgs.nixlore.dev>
References: <188719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188719#issuecomment-1810476433
X-GitHub-Login: colino17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @graham33 How did you deal with the gasket dependency? AFAICT this just builds the library but the gasket kernel driver is still needed. There's a gasket package nixpkgs but it seems to be having severe kernel compatibility issues.

I seem to have it working with a mini-PCIe Coral, using package tweaks from this issue as well as a separate Github issue for gasket.

My config is here:
[Coral Config](https://github.com/colino17/nixdots/blob/6291ecdccc3670c8e823b8e5f1fd5c0bb1a2993c/services/coral.nix)
[Gasket Package](https://github.com/colino17/nixdots/blob/main/packages/gasket.nix)
[LibEdgeTPU Package](https://github.com/colino17/nixdots/blob/main/packages/libedgetpu.nix)

Hope that helps.
