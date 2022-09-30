From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.fwupd: add remote list option
Date: Fri, 30 Sep 2022 12:31:43 +0000
Message-ID: <193694.rc984541281@nixpkgs.nixlore.dev>
In-Reply-To: <193694.patch.e03e61f62e69@nixpkgs.nixlore.dev>
References: <193694@nixpkgs.nixlore.dev> <193694.patch.e03e61f62e69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193694#discussion_r984541281
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fwupd.nix b/nixos/modules/services/hardware/fwupd.nix
> @@ -37,14 +37,24 @@ let
>    # to install it because it would create a cyclic dependency between
>    # the outputs. We also need to enable the remote,
>    # which should not be done by default.

This comment should be moved above `if cfg.enableTestRemote`.
