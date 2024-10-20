From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lighthouse: added option to disable/enable UPNP
Date: Sun, 20 Oct 2024 07:55:39 +0000
Message-ID: <236286.rc1807717736@nixpkgs.nixlore.dev>
In-Reply-To: <236286.patch.d9a2384fe62b@nixpkgs.nixlore.dev>
References: <236286@nixpkgs.nixlore.dev> <236286.patch.d9a2384fe62b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236286#discussion_r1807717736
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/ethereum/lighthouse.nix b/nixos/modules/services/blockchain/ethereum/lighthouse.nix
> @@ -47,6 +47,12 @@ in {
>                '';
>              };
>  
> +            disableUpnp = mkOption {
> +              type = types.bool;
> +              default = true;
> +              description = lib.mdDoc "Enables UPNP.";

If the option is `disableUpnp`, then it would make more sense to me for the description to be "Disables UPNP," and maybe expand the acronym?
