From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfdyndns: 0.0.3 -> 0.0.4; switch to openssl_3
Date: Fri, 12 May 2023 22:16:34 +0000
Message-ID: <231535.rc1192831665@nixpkgs.nixlore.dev>
In-Reply-To: <231535.patch.feb958c83e80@nixpkgs.nixlore.dev>
References: <231535@nixpkgs.nixlore.dev> <231535.patch.feb958c83e80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231535#discussion_r1192831665
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/dyndns/cfdyndns/default.nix b/pkgs/applications/networking/dyndns/cfdyndns/default.nix
> @@ -2,15 +2,15 @@
> [...]
>      repo = "cfdyndns";
>      rev = "v${version}";
> -    sha256 = "1fba0w2979dmc2wyggqx4fj52rrl1s2vpjk6mkj1811a848l1hdi";
> +    hash = "sha256-kgpTKhMvxuy+Q9M5U/PKJt7pZ2kSQxkCNjNu8aIyutg=";
>    };
>  
> -  cargoSha256 = "06qbagq4gvm5vk846lxskli02z9lqxsvis6ndq29bj0b9yyvdkay";
> +  cargoSha256 = "sha256-78TQkRHEbSaCyCM48hH1h8GG0BGJmC2zc7gTZc2t9Nc=";

```suggestion
  cargoHash = "sha256-78TQkRHEbSaCyCM48hH1h8GG0BGJmC2zc7gTZc2t9Nc=";
```

Let's make sure we stick with SRI hashes here :smile:
