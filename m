From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 16 Feb 2021 06:16:01 +0000
Message-ID: <113244.rc576571906@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.ecec39ed0835@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.ecec39ed0835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r576571906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/man.nix b/nixos/modules/services/misc/sourcehut/man.nix
> @@ -0,0 +1,105 @@
> [...]
> +      default = "mansrht";
> +      description = ''
> +        User for man.sr.ht.
> +      '';
> +    };
> +
> +    port = mkOption {
> +      type = types.int;

```suggestion
      type = types.port;
```
