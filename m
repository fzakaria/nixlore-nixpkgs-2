From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu-vm: support TPM usecases
Date: Sun, 30 Apr 2023 03:11:01 +0000
Message-ID: <229035.rc1181156576@nixpkgs.nixlore.dev>
In-Reply-To: <229035@nixpkgs.nixlore.dev>
References: <229035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229035#discussion_r1181156576
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/__init__.py b/nixos/lib/test-driver/test_driver/__init__.py
> @@ -77,6 +78,13 @@ def main() -> None:
> [...]
>          help="vlans to span by the driver",
>      )
> +    arg_parser.add_argument(
> +        "--tpms",
> +        metavar="TPMs",
> +        action=EnvDefault,
> +        envvar="tpms",
> +        help="tpms blob to initialize by the driver (in JSON)",

```suggestion
        "--tpm-instances",
        metavar="TPM_INSTANCES",
        action=EnvDefault,
        envvar="TPM_INSTANCES",
        help="tpm instances to initialize by the driver (JSON encoded)",
```
