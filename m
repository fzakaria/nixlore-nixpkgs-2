From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waydroid: 1.2.0 -> 1.2.1
Date: Thu, 16 Jun 2022 13:19:00 +0000
Message-ID: <176414.rc899074187@nixpkgs.nixlore.dev>
In-Reply-To: <176414.patch.d1daa6417e20@nixpkgs.nixlore.dev>
References: <176414@nixpkgs.nixlore.dev> <176414.patch.d1daa6417e20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176414#discussion_r899074187
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/waydroid/default.nix b/pkgs/os-specific/linux/waydroid/default.nix
> @@ -16,13 +16,13 @@
> [...]
> +  version = "1.2.1";
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;
>      rev = version;
> -    sha256 = "03d87sh443kn0j2mpih1g909khkx3wgb04h605f9jhd0znskkbmw";
> +    hash = "sha256-Sf1rl8GCSTuneuYroGqsm9Aq2rBurpyswOrfCq2mWOs=";

```suggestion
    sha256 = "sha256-Sf1rl8GCSTuneuYroGqsm9Aq2rBurpyswOrfCq2mWOs=";
```
Some update scripts don't understand `hash`.
