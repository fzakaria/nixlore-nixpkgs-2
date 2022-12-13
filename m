From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swraid/mdcheck: add mdcheck timer for swraid device scrub
Date: Tue, 13 Dec 2022 16:33:20 +0000
Message-ID: <204713.rc1047411308@nixpkgs.nixlore.dev>
In-Reply-To: <204713.patch.b0f1bebc7c9e@nixpkgs.nixlore.dev>
References: <204713@nixpkgs.nixlore.dev> <204713.patch.b0f1bebc7c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204713#discussion_r1047411308
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/mdcheck.nix b/nixos/modules/services/hardware/mdcheck.nix
> @@ -0,0 +1,62 @@
> [...]
> +    };
> +
> +    checkDuration = mkOption {
> +      type = types.str;
> +      default = "6 hours";
> +      description = lib.mdDoc ''
> +        When mdcheck starts to execute, this option controls how long should
> +        be spent on the scrub operation before stopping.  The default

```suggestion
        be spent on the scrub operation before stopping. The default
```
