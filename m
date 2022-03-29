From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Tue, 29 Mar 2022 13:39:06 +0000
Message-ID: <164943.rc837488533@nixpkgs.nixlore.dev>
In-Reply-To: <164943.patch.b7c62b8238db@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.patch.b7c62b8238db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r837488533
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -286,17 +291,11 @@ in rec {
>      };
>    };
>  
> -  serviceConfig = { name, config, ... }: {
> +  mkServiceConfig = path: { name, config, ... }: {

```suggestion
  serviceConfig = { name, config, ... }: {
```
