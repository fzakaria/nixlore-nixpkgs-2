From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-commander: 6.0.1 -> 7.2.0
Date: Sun, 20 Aug 2023 14:59:02 +0000
Message-ID: <250353.rc1299391606@nixpkgs.nixlore.dev>
In-Reply-To: <250353.patch.51bac8935cd0@nixpkgs.nixlore.dev>
References: <250353@nixpkgs.nixlore.dev> <250353.patch.51bac8935cd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250353#discussion_r1299391606
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix b/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
> @@ -12,17 +12,18 @@
> [...]
> +  version = "7.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "8go";
>      repo = "matrix-commander";
>      rev = "v${version}";
> -    sha256 = "sha256-NSoMGUQjy4TQXdzZcQfO2rUQDsuSzQnoGDpqFiLQHVQ=";
> +    sha256 = "sha256-qL6ARkAWu0FEuYK2e9Z9hMSfK4TW0kGgoIFUfJ8Dgwk=";

```suggestion
    hash = "sha256-qL6ARkAWu0FEuYK2e9Z9hMSfK4TW0kGgoIFUfJ8Dgwk=";
```
