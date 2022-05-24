From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/s3backer: init
Date: Tue, 24 May 2022 17:52:11 +0000
Message-ID: <169835.rc880798775@nixpkgs.nixlore.dev>
In-Reply-To: <169835.patch.b934e52be903@nixpkgs.nixlore.dev>
References: <169835@nixpkgs.nixlore.dev> <169835.patch.b934e52be903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169835#discussion_r880798775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/s3backer.nix b/nixos/modules/services/network-filesystems/s3backer.nix
> @@ -0,0 +1,97 @@
> [...]
> +    extraOptions = mkOption {
> +      default = null;
> +      type = types.nullOr types.lines;
> +      description = ''
> +        Extra command-line arguments to be passed to s3backer.
> +
> +        Leading and trailing whitespace is trimmed from each line, and blank lines and lines starting with # are ignored.  Each line contains exactly
> +             one command line argument (including internal whitespace, if any).

```suggestion
        Leading and trailing whitespace is trimmed from each line, and blank lines and lines starting with # are ignored.
        Each line contains exactly one command line argument (including internal whitespace, if any).
```
