From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] restish: init at 0.14.0
Date: Tue, 13 Sep 2022 17:28:56 +0000
Message-ID: <191094.rc969902990@nixpkgs.nixlore.dev>
In-Reply-To: <191094.patch.1b2afed62245@nixpkgs.nixlore.dev>
References: <191094@nixpkgs.nixlore.dev> <191094.patch.1b2afed62245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191094#discussion_r969902990
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/restish/default.nix b/pkgs/applications/misc/restish/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "CLI for interacting with REST-ish HTTP APIs with some nice features built-in";
> +    homepage = "https://rest.sh/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ fumesover ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.unix;
```
