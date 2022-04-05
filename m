From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update.py: updater vim updater
Date: Tue, 05 Apr 2022 15:56:13 +0000
Message-ID: <166941.rc842975501@nixpkgs.nixlore.dev>
In-Reply-To: <166941.patch.d525753eacb4@nixpkgs.nixlore.dev>
References: <166941@nixpkgs.nixlore.dev> <166941.patch.d525753eacb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166941#discussion_r842975501
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -12145,4 +12036,124 @@ final: prev:
> [...]
> +    src = fetchFromGitHub {
> +      owner = "neoclide";
> +      repo = "coc.nvim";
> +      rev = "d6a665bb13044d4899e2a3529c3ca68104d9b2f5";
> +      sha256 = "0pgzygvn5x2szm0fz12rlbblf1pk92r8p5fn8c7frxnmb2nsgsvd";
> +    };
> +    meta.homepage = "https://github.com/neoclide/coc.nvim/";
> +  };

Here o.O
