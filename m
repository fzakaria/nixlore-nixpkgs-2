From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-credential-gopass: init at 1.12.0
Date: Fri, 26 Feb 2021 16:21:22 +0000
Message-ID: <114457.rc583756357@nixpkgs.nixlore.dev>
In-Reply-To: <114457.patch.2700fd73aa49@nixpkgs.nixlore.dev>
References: <114457@nixpkgs.nixlore.dev> <114457.patch.2700fd73aa49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114457#discussion_r583756357
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gopass/git-credential.nix b/pkgs/tools/security/gopass/git-credential.nix
> @@ -0,0 +1,43 @@
> [...]
> +    sha256 = "sha256-IvYxpUMclDAKJ/EkRbNrX8eIFyhtY9Q0B0RipweieZA=";
> +  };
> +
> +  vendorSha256 = "sha256-N6eU6KsnUrYBK90ydwUH8LNkR9KRjgc4ciGOGvy7pw8=";
> +
> +  subPackages = [ "." ];
> +
> +  nativeBuildInputs = [ installShellFiles makeWrapper ];

```suggestion
  nativeBuildInputs = [ makeWrapper ];
```
