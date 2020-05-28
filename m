From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: init at 0.17.1
Date: Thu, 28 May 2020 17:28:23 +0000
Message-ID: <89106.rc432004147@nixpkgs.nixlore.dev>
In-Reply-To: <89106.patch.fd424c9105ed@nixpkgs.nixlore.dev>
References: <89106@nixpkgs.nixlore.dev> <89106.patch.fd424c9105ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89106#discussion_r432004147
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservice-irc.nix b/nixos/modules/services/misc/matrix-appservice-irc.nix
> @@ -0,0 +1,121 @@
> [...]
> +      type = bool;
> +      description = "Whether the daemon needs to bind to ports less than 1024 (e.g. for the ident service)";
> +      default = false;
> +    };
> +
> +    passwordKeyLength = mkOption {
> +      type = ints.unsigned;
> +      description = "Length of te key to encrypt IRC passwords";

```suggestion
      description = "Length of the key to encrypt IRC passwords";
```

Also what kind of encryption scheme is this? If RSA wouldn't 4096 be more appropriate these days?
