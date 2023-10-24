From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Tue, 24 Oct 2023 22:38:40 +0000
Message-ID: <258558.rc1370890442@nixpkgs.nixlore.dev>
In-Reply-To: <258558.r1695995275@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev> <258558.r1695995275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#discussion_r1370890442
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/c2FmZQ-server.nix b/nixos/modules/services/web-apps/c2FmZQ-server.nix
> @@ -0,0 +1,137 @@
> [...]
> +      type = types.port;
> +      default = 8080;
> +      description =  "The local port to use.";
> +    };
> +
> +    passphraseFile = mkOption {
> +      type = types.str;
> +      description = "Read the database passphrase from `FILE`.";

```suggestion
      description = "Path to file containing the database passphrase";
```
