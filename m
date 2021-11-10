From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tezos-node: init at 11.1
Date: Wed, 10 Nov 2021 14:46:16 +0000
Message-ID: <143320.rc746658016@nixpkgs.nixlore.dev>
In-Reply-To: <143320.rc745913028@nixpkgs.nixlore.dev>
References: <143320@nixpkgs.nixlore.dev> <143320.rc745913028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143320#discussion_r746658016
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/tezos/common.nix b/nixos/modules/services/blockchain/tezos/common.nix
> @@ -0,0 +1,98 @@
> +# SPDX-FileCopyrightText: 2021 TQ Tezos <https://tqtezos.com/>
> +#
> +# SPDX-License-Identifier: LicenseRef-MIT-TQ
> +

The terms of [the license](https://github.com/serokell/tezos-packaging/blob/master/LICENSES/LicenseRef-MIT-TQ.txt) require you to do two things when copying the code: include the original copyright notice and the permission notice. The nixpkgs repository is licensed under MIT, so the “permissions notice” part is covered, however you still do need to include the copyright notice. Frankly, the easiest way to comply with the license would be to keep the [REUSE](https://reuse.software/) header in the file – that’s what it is there for.

If you want, you can move the copyright notice elsewhere, but it has to be in the nixpkgs repository (preferably, in some way that makes it clear that it applies only to these files). If you want to remove the notice entirely, then you need permission not from Serokell, but from the copyright holder, which is TQ in this case.
