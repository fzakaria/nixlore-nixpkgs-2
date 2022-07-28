From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonic-pi: 3.3.1 -> 4.0.3
Date: Thu, 28 Jul 2022 19:19:07 +0000
Message-ID: <180732.rc932591066@nixpkgs.nixlore.dev>
In-Reply-To: <180732.patch.4ac01255867d@nixpkgs.nixlore.dev>
References: <180732@nixpkgs.nixlore.dev> <180732.patch.4ac01255867d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180732#discussion_r932591066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gl3w/default.nix b/pkgs/development/libraries/gl3w/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Simple OpenGL core profile loading";
> +    homepage = "https://github.com/skaslev/gl3w";
> +    license = licenses.unlicense;
> +    maintainers = with maintainers; [ lilyinstarlight ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.unix;
```
