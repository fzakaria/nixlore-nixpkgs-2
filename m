From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlsclient: init at 1.5, pam_dp9ik: init at 1.5
Date: Thu, 06 Jul 2023 12:46:50 +0000
Message-ID: <240960.rc1254387185@nixpkgs.nixlore.dev>
In-Reply-To: <240960.patch.5f97e78c64c6@nixpkgs.nixlore.dev>
References: <240960@nixpkgs.nixlore.dev> <240960.patch.5f97e78c64c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240960#discussion_r1254387185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -913,6 +916,32 @@ in
> [...]
> +    security.pam.dp9ik = {
> +      enable = mkEnableOption (
> +        lib.mdDoc ''
> +          Enables the dp9ik pam module provided by tlsclient.
> +
> +          If set, users can be authenticated against the 9front
> +          authentication server given in {option}`security.pam.dp9ik.authserver`.
> +        ''

```suggestion
        lib.mdDoc ''
          the dp9ik pam module provided by tlsclient.

          If set, users can be authenticated against the 9front
          authentication server given in {option}`security.pam.dp9ik.authserver`
        ''
```

see https://github.com/NixOS/nixpkgs/blob/458eb50c499b14c21bd496dcd50d9332f9fb5aff/lib/options.nix#L103
