From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/systems: add UEFI systems for i686, aarch64, x86_64 as examples
Date: Thu, 27 Apr 2023 10:10:01 +0000
Message-ID: <226145.rc1178935320@nixpkgs.nixlore.dev>
In-Reply-To: <226145.patch.619a58beb54e@nixpkgs.nixlore.dev>
References: <226145@nixpkgs.nixlore.dev> <226145.patch.619a58beb54e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226145#discussion_r1178935320
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -329,6 +329,16 @@ rec {
> [...]
> +      assertions = [
> +        { assertion = platform: platform.isWindows || platform.isUefi;
> +          message = ''
> +            The "COFF" object file format is for Windows or UEFI targets.
> +          '';
> +        }
> +      ];
> +    };

```suggestion
```
