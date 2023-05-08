From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cage: upgrade to wlroots 0_15
Date: Mon, 08 May 2023 09:26:58 +0000
Message-ID: <229711.c1538050791@nixpkgs.nixlore.dev>
In-Reply-To: <229711@nixpkgs.nixlore.dev>
References: <229711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229711#issuecomment-1538050791
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tried with `virtualisation.qemu.options = [ "-vga qxl" ]` ?

I tested it locally (nix-build . -A nixosTests.cage)， cage still doesn't start normally
