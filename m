From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add missing TPM2 build dependencies
Date: Mon, 04 Oct 2021 09:07:34 +0000
Message-ID: <139864.rc721176152@nixpkgs.nixlore.dev>
In-Reply-To: <139864.patch.e8fe1c9efeda@nixpkgs.nixlore.dev>
References: <139864@nixpkgs.nixlore.dev> <139864.patch.e8fe1c9efeda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139864#discussion_r721176152
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-cryptenroll.nix b/nixos/tests/systemd-cryptenroll.nix
> @@ -0,0 +1,43 @@
> +let

Please add this file to `nixos/tests/all-tests.nix` as well.
