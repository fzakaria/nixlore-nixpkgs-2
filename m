From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add ability to configure executable for redshift service
Date: Fri, 09 Oct 2020 09:29:59 +0000
Message-ID: <99019.rc502305690@nixpkgs.nixlore.dev>
In-Reply-To: <99019.patch.8c72cf16fa27@nixpkgs.nixlore.dev>
References: <99019@nixpkgs.nixlore.dev> <99019.patch.8c72cf16fa27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99019#discussion_r502305690
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -82,6 +82,15 @@ in {
>        '';
>      };
>  
> +    executable = mkOption {
> +      type = types.str;
> +      default = "/bin/redshift";
> +      example = "/bin/redshift-gtk";

```suggestion
      example = "${pkgs.redshift}/bin/redshift-gtk";
```
