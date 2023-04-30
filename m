From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu-vm: support TPM usecases
Date: Sun, 30 Apr 2023 03:16:22 +0000
Message-ID: <229035.rc1181156944@nixpkgs.nixlore.dev>
In-Reply-To: <229035@nixpkgs.nixlore.dev>
References: <229035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229035#discussion_r1181156944
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
> @@ -14,6 +14,14 @@ let
>  
>    vlans = map (m: m.virtualisation.vlans) (lib.attrValues config.nodes);
>    vms = map (m: m.system.build.vm) (lib.attrValues config.nodes);
> +  tpms = map (n:

```suggestion
  tpm_instances = map (n:
```
