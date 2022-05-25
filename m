From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3: 3.9 -> 3.10
Date: Wed, 25 May 2022 23:28:11 +0000
Message-ID: <174629.rc882197000@nixpkgs.nixlore.dev>
In-Reply-To: <174629@nixpkgs.nixlore.dev>
References: <174629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174629#discussion_r882197000
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
> @@ -24,32 +24,23 @@
> [...]
> +    sha256 = "sha256-4zdPp3X22dfZ5YlW3G5/OqeUxrt+NiFO9dk2XjEKXEg=";
>    };
>  
>    postPatch = ''
>      # Loosen dependency requirements.
>      substituteInPlace setup.py \
>        --replace "pytest==6.2.5" "pytest" \
>        --replace "gunicorn==20.0.4" "gunicorn" \

```suggestion
      --replace "gunicorn==20.0.4" "gunicorn"
```
