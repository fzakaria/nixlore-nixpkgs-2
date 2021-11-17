From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blocksat-cli: 0.4.0 -> 0.4.1
Date: Wed, 17 Nov 2021 09:27:36 +0000
Message-ID: <145970.rc751052063@nixpkgs.nixlore.dev>
In-Reply-To: <145970.rc750846325@nixpkgs.nixlore.dev>
References: <145970@nixpkgs.nixlore.dev> <145970.rc750846325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145970#discussion_r751052063
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blocksat-cli/default.nix b/pkgs/development/python-modules/blocksat-cli/default.nix
> @@ -35,11 +35,15 @@ buildPythonPackage rec {
> [...]
>      # disable tests which require being connected to the satellite
>      "--ignore=blocksatcli/test_satip.py"
> +    "--ignore=blocksatcli/api/test_listen.py"
> +    "--ignore=blocksatcli/api/test_msg.py"
>      "--ignore=blocksatcli/api/test_net.py"
>      # disable tests which require being online
>      "--ignore=blocksatcli/api/test_order.py"
>    ];

Thanks, PR in https://github.com/NixOS/nixpkgs/pull/146369
