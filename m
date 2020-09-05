From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/config: add defaultPackages option
Date: Sat, 05 Sep 2020 09:00:44 +0000
Message-ID: <97171.rc483929936@nixpkgs.nixlore.dev>
In-Reply-To: <97171.patch.74b3d66baf2f@nixpkgs.nixlore.dev>
References: <97171@nixpkgs.nixlore.dev> <97171.patch.74b3d66baf2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97171#discussion_r483929936
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -63,6 +68,21 @@ in
> [...]
> +        description = ''
> +          Set of packages users expect from a minimal linux istall.
> +          Like systemPackages, they appear in
> +          /run/current-system/sw.  These packages are
> +          automatically available to all users, and are
> +          automatically updated every time you rebuild the system
> +          configuration.
> +          When you want a more minimal system, set it to an empty list.

```suggestion
          If you want a more minimal system, set it to an empty list.
```
