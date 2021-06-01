From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: add storage.conf
Date: Tue, 01 Jun 2021 22:27:58 +0000
Message-ID: <125206.rc643524012@nixpkgs.nixlore.dev>
In-Reply-To: <125206.patch.ea47c2d3dafe@nixpkgs.nixlore.dev>
References: <125206@nixpkgs.nixlore.dev> <125206.patch.ea47c2d3dafe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125206#discussion_r643524012
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -48,6 +48,12 @@ in
>        description = "containers.conf configuration";
>      };
>  
> +    storageConf.settings = mkOption {

```suggestion
    storage.settings = mkOption {
```
To align this with `registries`. `containersConf` was used so the option wasn't `virtualisation.containers.containers.settings`
