From: "n0emis" <n0emis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add BatmanAdvanced options
Date: Sun, 14 Nov 2021 19:07:07 +0000
Message-ID: <145963.rc748895232@nixpkgs.nixlore.dev>
In-Reply-To: <145963.rc748893013@nixpkgs.nixlore.dev>
References: <145963@nixpkgs.nixlore.dev> <145963.rc748893013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145963#discussion_r748895232
X-GitHub-Login: n0emis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -381,6 +382,29 @@ let
> [...]
> +        ])
> +        (assertValueOneOf "GatewayMode" ["off" "client" "server"])
> +        (assertValueOneOf "Aggregation" boolValues)
> +        (assertValueOneOf "BridgeLoopAvoidance" boolValues)
> +        (assertValueOneOf "DistributedArpTable" boolValues)
> +        (assertValueOneOf "Fragmentation" boolValues)
> +        (assertInt "HopPenalty")
> +        (assertValueOneOf "HopPenalty" boolValues)

Oh, sorry. I c&p'd the wrong line there. fixed in ac2d88412bf
