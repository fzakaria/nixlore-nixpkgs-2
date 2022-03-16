From: "loicreynier" <loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libctl: init at 4.5.1
Date: Wed, 16 Mar 2022 07:56:45 +0000
Message-ID: <164369.rc827716487@nixpkgs.nixlore.dev>
In-Reply-To: <164369.patch.9cdf795143a2@nixpkgs.nixlore.dev>
References: <164369@nixpkgs.nixlore.dev> <164369.patch.9cdf795143a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164369#discussion_r827716487
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libctl/default.nix b/pkgs/development/libraries/libctl/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "uOydBWYPXSBUi+4MM6FNx6B5l2to7Ny9Uc1MMTV9bGA=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook guile pkg-config ];
> +
> +  meta = with lib; {
> +    description = "A Guile-based library for supporting flexible control files in scienti
> +fic simulations.";

```suggestion
    description = "Guile-based library for supporting flexible control files in scientific simulations";
```

See [Submitting Changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes).
