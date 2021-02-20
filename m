From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krapslog: init at 0.1.2
Date: Sat, 20 Feb 2021 13:40:19 +0000
Message-ID: <113748.rc579658751@nixpkgs.nixlore.dev>
In-Reply-To: <113748.rc579596841@nixpkgs.nixlore.dev>
References: <113748@nixpkgs.nixlore.dev> <113748.rc579596841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113748#discussion_r579658751
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/krapslog/default.nix b/pkgs/tools/misc/krapslog/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "krapslog-rs";
> +    rev = "${version}";
> +    sha256 = "1yllvy3z3115aqxhnjn9rq2z67rgf2w53naygnl6ixpjhpafcr3k";
> +  };
> +
> +  cargoSha256 = "05gvl6yiyibcdscdf9a6k28xizdr5kfqbhynfbjny2hpqqjmnxzl";
> +
> +  nativeBuildInputs = [ ];

Thanks for reviewing.
