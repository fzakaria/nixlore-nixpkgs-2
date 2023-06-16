From: "khaser" <khaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.lime: init at 0.2.0.1
Date: Fri, 16 Jun 2023 11:11:32 +0000
Message-ID: <237973.rc1232111414@nixpkgs.nixlore.dev>
In-Reply-To: <237973.rc1231708945@nixpkgs.nixlore.dev>
References: <237973@nixpkgs.nixlore.dev> <237973.rc1231708945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237973#discussion_r1232111414
X-GitHub-Login: khaser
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

You are right, we don't need `scikit-learn-extra`. Fixed
