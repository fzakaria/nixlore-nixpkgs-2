From: "jfroche" <jfroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tang: create module for tang server
Date: Sun, 08 Oct 2023 12:18:50 +0000
Message-ID: <247037.rc1349687898@nixpkgs.nixlore.dev>
In-Reply-To: <247037.rc1342963452@nixpkgs.nixlore.dev>
References: <247037@nixpkgs.nixlore.dev> <247037.rc1342963452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247037#discussion_r1349687898
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tang.nix b/nixos/modules/services/security/tang.nix
> @@ -0,0 +1,95 @@
> [...]
> +        Whitelist a list of address prefixes.
> +        Preferably, internal addresses should be used.
> +      '';
> +    };
> +
> +  };
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.tang ];

Good catch, thank you
