From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.txtai: init at 5.5.1
Date: Tue, 01 Aug 2023 12:07:49 +0000
Message-ID: <246489.rc1280530834@nixpkgs.nixlore.dev>
In-Reply-To: <246489.rc1280522313@nixpkgs.nixlore.dev>
References: <246489@nixpkgs.nixlore.dev> <246489.rc1280522313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246489#discussion_r1280530834
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
> @@ -0,0 +1,145 @@
> [...]
> +, scikit-learn
> +, sentence-transformers
> +, croniter
> +, openpyxl
> +, requests
> +, xmltodict
> +# native check inputs
> +, unittestCheckHook

The comments about the inputs are there to help when you compare against the original setup.py or project.toml. it's easier that way to know where things are coming from.
