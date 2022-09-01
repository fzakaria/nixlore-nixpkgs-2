From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin4: 6.12 -> 6.13, add email module options
Date: Thu, 01 Sep 2022 13:07:42 +0000
Message-ID: <188575.rc960632827@nixpkgs.nixlore.dev>
In-Reply-To: <188575.patch.73f09f2145b4@nixpkgs.nixlore.dev>
References: <188575@nixpkgs.nixlore.dev> <188575.patch.73f09f2145b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188575#discussion_r960632827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/pgadmin.nix b/nixos/modules/services/admin/pgadmin.nix
> @@ -49,6 +49,54 @@ in
>        type = types.path;
>      };
>  
> +    emailServer = {
> +      enable = mkOption {
> +        description = lib.mdDoc ''
> +          Enable SMTP email server. This is necessary, if you want to use password recovery or change the own password.

```suggestion
          Enable SMTP email server. This is necessary, if you want to use password recovery or change your own password.
```
