From: "robertoszek" <robertoszek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pleroma-bot: init at 0.8.6
Date: Sun, 28 Feb 2021 21:48:32 +0000
Message-ID: <114670.rc584366398@nixpkgs.nixlore.dev>
In-Reply-To: <114670.rc584366017@nixpkgs.nixlore.dev>
References: <114670@nixpkgs.nixlore.dev> <114670.rc584366017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114670#discussion_r584366398
X-GitHub-Login: robertoszek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pleroma-bot/default.nix b/pkgs/development/python-modules/pleroma-bot/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    owner  = "robertoszek";
> +    repo   = "pleroma-bot";
> +    rev    = "0.8.6";
> +    sha256 = "1q0xhgqq41zbqiawpd4kbdx41zhwxxp5ipn1c2rc8d7pjyb5p75w";
> +  };
> +
> +  checkInputs = [ pytest ];
> +  checkPhase = "pytest";

Yep, I just tried and executes all tests as expected. Thanks for the suggestion
