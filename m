From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tmux.fish: init at e2f67a396c501972a56504fde4065a8c28feba50
Date: Mon, 03 Apr 2023 08:32:17 +0000
Message-ID: <214975.rc1155646058@nixpkgs.nixlore.dev>
In-Reply-To: <214975.r1368527374@nixpkgs.nixlore.dev>
References: <214975@nixpkgs.nixlore.dev> <214975.r1368527374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214975#discussion_r1155646058
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/tmux.nix b/pkgs/shells/fish/plugins/tmux.nix
> @@ -0,0 +1,21 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "budimanjojo";
> +    repo = "tmux.fish";
> +    rev = "${version}";
> +    sha256 = "sha256-rH3hpjy7/LRFw8d+d28DZNAPUFLW0MqpxVbnEa4GK1k=";
> +  };
> +
> +  checkInputs = [ tmux ];

```suggestion
```

There is no test in upstream, so it does not need `checkInputs`.
