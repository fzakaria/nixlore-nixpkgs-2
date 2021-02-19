From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.twitterapi: init 2.6.6
Date: Fri, 19 Feb 2021 18:27:32 +0000
Message-ID: <113701.rc579389243@nixpkgs.nixlore.dev>
In-Reply-To: <113701.patch.3ce904abb61c@nixpkgs.nixlore.dev>
References: <113701@nixpkgs.nixlore.dev> <113701.patch.3ce904abb61c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113701#discussion_r579389243
X-GitHub-Login: SuperSandro2000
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

I don't understand.
