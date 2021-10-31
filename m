From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailman related updates
Date: Sun, 31 Oct 2021 11:33:03 +0000
Message-ID: <142153.rc739797058@nixpkgs.nixlore.dev>
In-Reply-To: <142153.rc739792818@nixpkgs.nixlore.dev>
References: <142153@nixpkgs.nixlore.dev> <142153.rc739792818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142153#discussion_r739797058
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/default.nix b/pkgs/servers/mail/mailman/default.nix
> @@ -1,23 +1,50 @@
> [...]
> +        propagatedBuildInputs = oldAttrs.propagatedBuildInputs ++ [ python-editor ];
> +        src = oldAttrs.src.override {
> +          inherit version;
> +          sha256 = "sha256-oh/t67P7j2u7ulGhERTwjHhwk3cFE4TJxerVcF7pOlE=";
> +        };
> +      });
> +    };
> +  };

since making this pr arch has applied a similar patch https://github.com/archlinux/svntogit-community/commit/8cf572ed315b30dbbec0ba821758ecc3db6cb064#diff-37538beb61ff63edebbf735dfcf39e5d732f49183d6beb097169d971875ca422
