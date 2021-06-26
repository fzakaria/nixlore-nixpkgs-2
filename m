From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pycritty: init at 0.3.5
Date: Sat, 26 Jun 2021 06:28:55 +0000
Message-ID: <128166.rc659127991@nixpkgs.nixlore.dev>
In-Reply-To: <128166.patch.0b99ed93f941@nixpkgs.nixlore.dev>
References: <128166@nixpkgs.nixlore.dev> <128166.patch.0b99ed93f941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128166#discussion_r659127991
X-GitHub-Login: fabaff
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




```suggestion
  };
}
```

I would like to suggest to use `nixpkgs-fmt` for the initial formatting. Otherwise if another person is providing an update then the style will be updated anyway.
