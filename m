From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-azure-login: init at 3.3.0
Date: Mon, 05 Apr 2021 19:18:31 +0000
Message-ID: <110634.rc607277758@nixpkgs.nixlore.dev>
In-Reply-To: <110634.patch.e6a047b14bff@nixpkgs.nixlore.dev>
References: <110634@nixpkgs.nixlore.dev> <110634.patch.e6a047b14bff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110634#discussion_r607277758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -13,6 +13,21 @@ let
>          export NG_CLI_ANALYTICS=false
>        '';
>      };
> +
> +    aws-azure-login = super.aws-azure-login.override (
> +      if stdenv.isDarwin
> +      then {}
> +      else {

```suggestion
     {
```

this is not valid fox nixpkgs. Please use broken or platform instead.
