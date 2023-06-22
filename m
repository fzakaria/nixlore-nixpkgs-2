From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.sway: don't use ORC
Date: Thu, 22 Jun 2023 06:26:45 +0000
Message-ID: <238997.rc1238053975@nixpkgs.nixlore.dev>
In-Reply-To: <238997.patch.5bd226bfd912@nixpkgs.nixlore.dev>
References: <238997@nixpkgs.nixlore.dev> <238997.patch.5bd226bfd912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238997#discussion_r1238053975
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sway.nix b/nixos/tests/sway.nix
> @@ -45,6 +45,10 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
>            regular2 = foreground;

We can remove this now, right?
