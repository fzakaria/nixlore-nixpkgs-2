From: "robertoszek" <robertoszek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pleroma-bot: init at 0.8.6
Date: Mon, 01 Mar 2021 09:16:30 +0000
Message-ID: <114670.rc584551148@nixpkgs.nixlore.dev>
In-Reply-To: <114670.rc584510880@nixpkgs.nixlore.dev>
References: <114670@nixpkgs.nixlore.dev> <114670.rc584510880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114670#discussion_r584551148
X-GitHub-Login: robertoszek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pleroma-bot/default.nix b/pkgs/development/python-modules/pleroma-bot/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo   = "pleroma-bot";
> +    rev    = "0.8.6";
> +    sha256 = "1q0xhgqq41zbqiawpd4kbdx41zhwxxp5ipn1c2rc8d7pjyb5p75w";
> +  };
> +
> +  checkInputs = [ pytestCheckHook ];
> +
> +  buildInputs = [ requests-mock ];

Thanks for the explanation, your guidance has been immensely helpful 👍
