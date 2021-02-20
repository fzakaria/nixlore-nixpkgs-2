From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.twitterapi: init 2.6.6
Date: Sat, 20 Feb 2021 09:27:02 +0000
Message-ID: <113701.rc579629828@nixpkgs.nixlore.dev>
In-Reply-To: <113701.rc579389243@nixpkgs.nixlore.dev>
References: <113701@nixpkgs.nixlore.dev> <113701.rc579389243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113701#discussion_r579629828
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/twitterapi/default.nix b/pkgs/development/python-modules/twitterapi/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    requests
> +    requests_oauthlib
> +  ];
> +
> +  # Tests are only available the moment

Me neither. Thanks that pstream addressed https://github.com/geduldig/TwitterAPI/issues/172, I can make it a real sentence.
