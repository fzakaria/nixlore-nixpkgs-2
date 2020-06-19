From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wasabibackend: init 1.1.11.1
Date: Fri, 19 Jun 2020 16:33:11 +0000
Message-ID: <90884.rc442939357@nixpkgs.nixlore.dev>
In-Reply-To: <90884.patch.d07ba3e96281@nixpkgs.nixlore.dev>
References: <90884@nixpkgs.nixlore.dev> <90884.patch.d07ba3e96281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90884#discussion_r442939357
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wasabibackend.nix b/nixos/modules/services/networking/wasabibackend.nix
> @@ -0,0 +1,158 @@
> [...]
> +          default = "password";
> +          description = "RPC password for the bitcoin endpoint. Warning: this is stored in cleartext in the Nix store! Use <literal>configFile</literal> or <literal>passwordFile</literal> if needed.";
> +        };
> +
> +        passwordFile = mkOption {
> +          type = types.nullOr types.path;
> +          default = null;
> +          description = "File that contains the password the the RPC user.";

```suggestion
          description = "File that contains the password of the RPC user.";
```
