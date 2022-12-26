From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] networking/nftables: add .tables property and disable ruleset flushing by default
Date: Mon, 26 Dec 2022 09:41:42 +0000
Message-ID: <207758.rc1057163176@nixpkgs.nixlore.dev>
In-Reply-To: <207758.patch.369e18f1c78c@nixpkgs.nixlore.dev>
References: <207758@nixpkgs.nixlore.dev> <207758.patch.369e18f1c78c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207758#discussion_r1057163176
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -28,6 +57,7 @@ in
>            <https://wiki.nftables.org/wiki-nftables/index.php/Troubleshooting#Question_4._How_do_nftables_and_iptables_interact_when_used_on_the_same_system.3F>.
>          '';
>      };
> +    networking.nftables.flushRuleset = mkEnableOption lib.mdDoc "Flush the entire ruleset on each reload.";

```suggestion
    networking.nftables.flushRuleset = mkEnableOption (lib.mdDoc "Flush the entire ruleset on each reload.");
```
