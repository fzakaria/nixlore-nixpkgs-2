From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/arion: init
Date: Fri, 29 Oct 2021 16:14:04 +0000
Message-ID: <143451.rc739372075@nixpkgs.nixlore.dev>
In-Reply-To: <143451.patch.c0deeb0592e3@nixpkgs.nixlore.dev>
References: <143451@nixpkgs.nixlore.dev> <143451.patch.c0deeb0592e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143451#discussion_r739372075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/arion.nix b/nixos/modules/virtualisation/arion.nix
> @@ -0,0 +1,105 @@
> [...]
> +{
> +
> +  options = {
> +    virtualisation.arion = {
> +      backend = mkOption {
> +        type = types.enum [ "podman-socket" "docker" ];
> +        description = ''
> +          Which container implementation to use.

```suggestion
          Which container engine to use.
```
