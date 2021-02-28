From: "robertoszek" <robertoszek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pleroma-bot: init at 0.8.6
Date: Sun, 28 Feb 2021 16:58:40 +0000
Message-ID: <114670.rc584325648@nixpkgs.nixlore.dev>
In-Reply-To: <114670.rc584316805@nixpkgs.nixlore.dev>
References: <114670@nixpkgs.nixlore.dev> <114670.rc584316805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114670#discussion_r584325648
X-GitHub-Login: robertoszek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pleroma-bot/default.nix b/pkgs/development/python-modules/pleroma-bot/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "85056df457a49f2adbd36349d821c9401003d91a753de6456ceb805770e38c13";
> +  };
> +
> +  doCheck = false;
> +  propagatedBuildInputs = [ pyaml requests requests_oauthlib oauthlib ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/robertoszek/pleroma-bot";

I wasn't completely sure what the ```homepage``` value should've been in this case. This clears things up, thanks.
