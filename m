From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu-vm: support TPM usecases
Date: Sun, 30 Apr 2023 03:16:50 +0000
Message-ID: <229035.rc1181156976@nixpkgs.nixlore.dev>
In-Reply-To: <229035@nixpkgs.nixlore.dev>
References: <229035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229035#discussion_r1181156976
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
> @@ -98,6 +114,7 @@ let
>            --set startScripts "''${vmStartScripts[*]}" \
>            --set testScript "$out/test-script" \
>            --set vlans '${toString vlans}' \
> +          --set tpms '${builtins.toJSON tpms}' \

```suggestion
          --set tpm_instances '${builtins.toJSON tpm_instances}' \
```
