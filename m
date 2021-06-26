From: "jperras" <jperras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pycritty: init at 0.3.5
Date: Sat, 26 Jun 2021 14:52:43 +0000
Message-ID: <128166.rc659176983@nixpkgs.nixlore.dev>
In-Reply-To: <128166.rc659127991@nixpkgs.nixlore.dev>
References: <128166@nixpkgs.nixlore.dev> <128166.rc659127991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128166#discussion_r659176983
X-GitHub-Login: jperras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycritty/default.nix b/pkgs/development/python-modules/pycritty/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  meta = with lib; {
> +    description = "A CLI tool for changing your alacritty configuration on the fly.";
> +    homepage    = "https://github.com/antoniosarosi/pycritty";
> +    license     = licenses.mit;
> +    maintainers = with maintainers; [ jperras ];
> +  };
> +
> +}

@fabaff I've run `nixpkgs-fmt` on the PR. Thanks for pointing that out!
