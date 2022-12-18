From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iay: init at 0.4.0
Date: Sun, 18 Dec 2022 12:54:01 +0000
Message-ID: <206688.rc1051595100@nixpkgs.nixlore.dev>
In-Reply-To: <206688.patch.1bf3622e485e@nixpkgs.nixlore.dev>
References: <206688@nixpkgs.nixlore.dev> <206688.patch.1bf3622e485e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206688#discussion_r1051595100
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/iay/default.nix b/pkgs/tools/misc/iay/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    sha256 = "0r2yp34gxkh32amrysfj1jg543dh0kyqxzcx0zyi6a8y9232d8ky";
> +  };
> +
> +  cargoHash = "sha256-SMqiwM6LrXXjV4Mb2BY9WbeKKPkxiYxPyZ4aepVIAqU=";
> +
> +  meta = with lib; {
> +    description =
> +      "iay! The minimalistic, blazing-fast, and extendable prompt for bash and zsh.";

```suggestion
    description = "Minimalistic, blazing-fast, and extendable prompt for bash and zsh";
```

short descriptions should never be self-referent and should never end with punctuation marks
