From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.lime: init at 0.2.0.1
Date: Fri, 16 Jun 2023 02:17:34 +0000
Message-ID: <237973.rc1231708945@nixpkgs.nixlore.dev>
In-Reply-To: <237973.patch.e8c418cb95b7@nixpkgs.nixlore.dev>
References: <237973@nixpkgs.nixlore.dev> <237973.patch.e8c418cb95b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237973#discussion_r1231708945
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lime/default.nix b/pkgs/development/python-modules/lime/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs =  [
> +    matplotlib
> +    numpy
> +    scipy
> +    tqdm
> +    scikit-learn-extra

Do we need `scikit-learn-extra`?
It seems that lime itself depends on just `scikit-learn`.
