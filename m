From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fschat: init at 0.2.28
Date: Fri, 15 Sep 2023 12:05:21 +0000
Message-ID: <250918.rc1327195744@nixpkgs.nixlore.dev>
In-Reply-To: <250918@nixpkgs.nixlore.dev>
References: <250918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250918#discussion_r1327195744
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastchat/default.nix b/pkgs/development/python-modules/fastchat/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +      torch
> +      transformers
> +      protobuf
> +    ];
> +  };
> +
> +  pythonImportsCheck = [ "fastchat" ];
> +  doCheck = false;

It does seem difficult to run the test in a sandbox.
Could you add a comment?
