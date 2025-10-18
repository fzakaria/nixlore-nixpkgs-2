From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Sat, 18 Oct 2025 01:27:47 +0000
Message-ID: <158513.rc2441505931@nixpkgs.nixlore.dev>
In-Reply-To: <158513.patch.d1a069c8d3bd@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev> <158513.patch.d1a069c8d3bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#discussion_r2441505931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pwquality/default.nix b/nixos/modules/security/pwquality/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  options = {
> +    security.pwquality = {
> +      package = lib.mkPackageOption pkgs "libpwquality" { };
> +
> +      pam = {
> +        # enabled and enforced between pam.nix
> +        # setting adopted by definition in pamOpts for `security.pam.services.<name>.pwquality`
> +        enable = lib.mkEnableOption "Enable PAM pwquality system globally to enforce complex passwords.";

```suggestion
        enable = lib.mkEnableOption "PAM pwquality system globally to enforce complex passwords";
```
