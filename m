From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gocd-agent nixos/gocd-server: add types
Date: Fri, 29 Jan 2021 08:52:04 +0000
Message-ID: <111125.rc566666329@nixpkgs.nixlore.dev>
In-Reply-To: <111125.patch.c1b25f252948@nixpkgs.nixlore.dev>
References: <111125@nixpkgs.nixlore.dev> <111125.patch.c1b25f252948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111125#discussion_r566666329
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gocd-agent/default.nix b/nixos/modules/services/continuous-integration/gocd-agent/default.nix
> @@ -105,6 +106,7 @@ in {
>  
>        extraOptions = mkOption {
>          default = [ ];
> +        type = types.listOf type.str;

```suggestion
        type = types.listOf types.str;
```
