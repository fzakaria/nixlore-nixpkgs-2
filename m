From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/update-users-groups: let hashedPassword take precedence over initialHashedPassword
Date: Fri, 24 Feb 2023 01:50:40 +0000
Message-ID: <209606.rc1116421598@nixpkgs.nixlore.dev>
In-Reply-To: <209606.patch.a23ef8fb795c@nixpkgs.nixlore.dev>
References: <209606@nixpkgs.nixlore.dev> <209606.patch.a23ef8fb795c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209606#discussion_r1116421598
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -273,6 +273,9 @@ let
>            {command}`passwd` command. Otherwise, it's
>            equivalent to setting the {option}`hashedPassword` option.
>  
> +          Note that the {option}`hashedPassword` option will still
> +          override this option if both are set.

I'm unsure where the "still" comes into play here, which reads as if it's mentioned before this line.

```suggestion
          Note that the {option}`hashedPassword` option will
          override this option if both are set.
```
