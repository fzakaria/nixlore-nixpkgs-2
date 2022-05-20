From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.icontract: init at 2.6.1
Date: Fri, 20 May 2022 12:06:27 +0000
Message-ID: <173140.rc878075310@nixpkgs.nixlore.dev>
In-Reply-To: <173140.rc877311200@nixpkgs.nixlore.dev>
References: <173140@nixpkgs.nixlore.dev> <173140.rc877311200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173140#discussion_r878075310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icontract/default.nix b/pkgs/development/python-modules/icontract/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-QyuegyjVyRLQS0DjBJXpTDNeBM7LigGJ5cztVOO7e3Y=";
> +  };
> +
> +  preCheck = ''
> +    # needs to be set for tests
> +    # see https://github.com/Parquery/icontract/blob/aaeb1b06780a34b05743377e4cb2458780e808d3/precommit.py#L57
> +    export ICONTRACT_SLOW=1

Can you update the comment to better reflect that? I don't think that is very clear.
