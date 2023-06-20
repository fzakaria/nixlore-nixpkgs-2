From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symengine: 0.9.0 -> 0.10.1
Date: Tue, 20 Jun 2023 19:11:05 +0000
Message-ID: <238542.rc1235717205@nixpkgs.nixlore.dev>
In-Reply-To: <238542.patch.d0d3fe37ed69@nixpkgs.nixlore.dev>
References: <238542@nixpkgs.nixlore.dev> <238542.patch.d0d3fe37ed69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238542#discussion_r1235717205
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/symengine/default.nix b/pkgs/development/libraries/symengine/default.nix
> @@ -5,24 +5,20 @@
> [...]
> +  version = "0.10.1";
>  
>    src = fetchFromGitHub {
>      owner = "symengine";
>      repo = "symengine";
>      rev = "v${version}";
> -    sha256 = "sha256-5KpxBusJCuwrfFWHbrRKlH6Ic7YivYqz2m+BCbNfZp0=";
> +    sha256 = "sha256-qTu0vS9K6rrr/0SXKpGC9P1QSN/AN7hyO/4DrGvhxWM=";

```suggestion
    hash = "sha256-qTu0vS9K6rrr/0SXKpGC9P1QSN/AN7hyO/4DrGvhxWM=";
```
