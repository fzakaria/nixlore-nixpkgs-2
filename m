From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tinc: rfc42 and tests
Date: Sun, 06 Dec 2020 15:33:17 +0000
Message-ID: <106073.rc537062642@nixpkgs.nixlore.dev>
In-Reply-To: <106073.patch.499e366d7b71@nixpkgs.nixlore.dev>
References: <106073@nixpkgs.nixlore.dev> <106073.patch.499e366d7b71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106073#discussion_r537062642
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinc.nix b/nixos/modules/services/networking/tinc.nix
> @@ -1,13 +1,154 @@
> [...]
> +  hostSubmodule = { config, ... }: {
> +    options = {
> +      addresses = mkOption {
> +        type = types.listOf (types.submodule addressSubmodule);
> +        default = [ ];
> +        description = ''
> +          The external address where the host can be reached. This will set this
> +          host's `settings.Address` option.

```suggestion
          host's <option>settings.Address</option> option.
```
