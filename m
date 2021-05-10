From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.rtoml: init at 0.6.1
Date: Mon, 10 May 2021 06:38:46 +0000
Message-ID: <122400.rc629082707@nixpkgs.nixlore.dev>
In-Reply-To: <122400.patch.96c7e04740ea@nixpkgs.nixlore.dev>
References: <122400@nixpkgs.nixlore.dev> <122400.patch.96c7e04740ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122400#discussion_r629082707
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rtoml/default.nix b/pkgs/development/python-modules/rtoml/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  checkInputs = [ pytestCheckHook ];
> +  preCheck = ''
> +    cd tests
> +  '';
> +
> +  meta = with lib; {
> +    description = "A better TOML library for python implemented in rust";

Opinionated change.

```suggestion
    description = "TOML library for Python";
```

"Better", "faster", "super cool", "best in the world" could all be true :wink:
