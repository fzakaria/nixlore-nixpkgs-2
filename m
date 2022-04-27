From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init harec and hare
Date: Wed, 27 Apr 2022 13:48:06 +0000
Message-ID: <170569.rc859823663@nixpkgs.nixlore.dev>
In-Reply-To: <170569.patch.8fa94a95d013@nixpkgs.nixlore.dev>
References: <170569@nixpkgs.nixlore.dev> <170569.patch.8fa94a95d013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170569#discussion_r859823663
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hare/hare.nix b/pkgs/development/compilers/hare/hare.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://harelang.org";
> +    description =
> +      "Systems programming language designed to be simple, stable, and robust";
> +    maintainers = with maintainers; [ ninjin ];
> +    license = licenses.gpl3Only; # Standard library is mpl20.

```suggestion
    license = with licenses; [ gpl3Only mpl20 ]; # Standard library is mpl20.
```
