From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 14 Feb 2023 14:52:18 +0000
Message-ID: <216245.rc1105929757@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1105929757
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/howdy.nix b/nixos/modules/services/security/howdy.nix
> @@ -0,0 +1,70 @@
> [...]
> +{
> +  options = {
> +    services.howdy = {
> +      enable = mkEnableOption (mdDoc "Howdy and PAM module for face recognition");
> +
> +      package = mkPackageOptionMD pkgs "howdy" {} // {
> +        description = mdDoc "Howdy package to use.";
> +      };

```suggestion
      package = mkPackageOptionMD pkgs "howdy" {};
```
the default text should be fine in this case (the other one deviated significantly)
