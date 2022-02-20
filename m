From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio-certgen: 0.0.2 -> 1.0.1
Date: Sun, 20 Feb 2022 13:19:25 +0000
Message-ID: <160941.rc810625007@nixpkgs.nixlore.dev>
In-Reply-To: <160941.patch.ca9301834ae7@nixpkgs.nixlore.dev>
References: <160941@nixpkgs.nixlore.dev> <160941.patch.ca9301834ae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160941#discussion_r810625007
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/minio-certgen/default.nix b/pkgs/tools/security/minio-certgen/default.nix
> @@ -2,16 +2,16 @@
> [...]
>      repo = "certgen";
>      rev = "v${version}";
> -    sha256 = "sha256-HtzcoEUMt3LpQNyT0wGcmc4Q70QqHx7QpjrDh4YSO/Q=";
> +    sha256 = "sha256-YLFrW0w1H6u/lTP4fWPcRFTG9gIm228J2KcE4VSeG2Q=";
>    };
>  
> -  vendorSha256 = "sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=";
> +  vendorSha256 = null;

```suggestion
  vendorSha256 = "sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=";
```

How to fix this?
Note: Null also seems to work.
