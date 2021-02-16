From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 16 Feb 2021 06:16:15 +0000
Message-ID: <113244.rc576571973@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.609d7f3706b2@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.609d7f3706b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r576571973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/paste.nix b/nixos/modules/services/misc/sourcehut/paste.nix
> @@ -0,0 +1,116 @@
> [...]
> +      default = "pastesrht";
> +      description = ''
> +        User for paste.sr.ht.
> +      '';
> +    };
> +
> +    port = mkOption {
> +      type = types.int;

```suggestion
      type = types.port;
```
