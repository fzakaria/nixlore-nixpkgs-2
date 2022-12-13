From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/atuin: init module
Date: Tue, 13 Dec 2022 16:53:49 +0000
Message-ID: <205712.rc1047439282@nixpkgs.nixlore.dev>
In-Reply-To: <205712.patch.a935888d4523@nixpkgs.nixlore.dev>
References: <205712@nixpkgs.nixlore.dev> <205712.patch.a935888d4523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205712#discussion_r1047439282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/atuin.nix b/nixos/modules/services/misc/atuin.nix
> @@ -0,0 +1,87 @@
> [...]
> +      host = mkOption {
> +        type = types.str;
> +        default = "127.0.0.1";
> +        description = mdDoc "The host address the atuin server should listen on.";
> +      };
> +
> +      port = mkOption {
> +        type = types.ints.u16;

```suggestion
        type = types.port;
```
