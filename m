From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrbk: fix ordering of subsections and refactor
Date: Wed, 19 Oct 2022 15:25:36 +0000
Message-ID: <196617.rc999618478@nixpkgs.nixlore.dev>
In-Reply-To: <196617.patch.50eb816d2994@nixpkgs.nixlore.dev>
References: <196617@nixpkgs.nixlore.dev> <196617.patch.50eb816d2994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196617#discussion_r999618478
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/btrbk-section-order.nix b/nixos/tests/btrbk-section-order.nix
> @@ -0,0 +1,43 @@
> +import ./make-test-python.nix ({ lib, pkgs, ... }: {

a reference to the issue and an explanation of what order is wrong and what order is ok would be nice. Especially as this test is whitespace sensitive, so we will probably have to bless changes in the future and at this point we will need to know what exactly is ok and what is not.
