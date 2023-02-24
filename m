From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/update-users-groups: let hashedPassword take precedence over initialHashedPassword
Date: Fri, 24 Feb 2023 01:50:55 +0000
Message-ID: <209606.rc1116421683@nixpkgs.nixlore.dev>
In-Reply-To: <209606.patch.a23ef8fb795c@nixpkgs.nixlore.dev>
References: <209606@nixpkgs.nixlore.dev> <209606.patch.a23ef8fb795c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209606#discussion_r1116421683
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -291,6 +294,9 @@ let
>            is world-readable in the Nix store, so it should only be
>            used for guest accounts or passwords that will be changed
>            promptly.
> +
> +          Note that the {option}`password` option will still override
> +          this option if both are set.

Ditto.

```suggestion
          Note that the {option}`password` option will override
          this option if both are set.
```
