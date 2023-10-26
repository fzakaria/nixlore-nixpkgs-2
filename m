From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Thu, 26 Oct 2023 01:46:19 +0000
Message-ID: <258558.rc1372480274@nixpkgs.nixlore.dev>
In-Reply-To: <258558@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#discussion_r1372480274
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/c2FmZQ-server.nix b/nixos/modules/services/web-apps/c2FmZQ-server.nix
> @@ -0,0 +1,138 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.c2FmZQ-server = {
> +      description = "c2FmZQ is an application that can securely encrypt, store, and share files, including but not limited to pictures and videos.";
> +      documentation = [ "https://github.com/c2FmZQ/c2FmZQ" ];

While the README is implicitly on the frontpage of the repository, this is probably better.

```suggestion
      documentation = [ "https://github.com/c2FmZQ/c2FmZQ/blob/main/README.md" ];
```
