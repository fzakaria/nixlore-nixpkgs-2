From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/docker: add daemon.settings option
Date: Tue, 19 Oct 2021 15:36:23 +0000
Message-ID: <141549.rc731999035@nixpkgs.nixlore.dev>
In-Reply-To: <141549.patch.f085d82ce059@nixpkgs.nixlore.dev>
References: <141549@nixpkgs.nixlore.dev> <141549.patch.f085d82ce059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141549#discussion_r731999035
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -52,6 +53,20 @@ in
>            '';
>        };
>  
> +    daemon.settings =

```suggestion
    daemon.settings = mkOption {
```
