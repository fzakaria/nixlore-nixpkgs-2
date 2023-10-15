From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireplumber: 0.4.14 -> 0.4.15
Date: Sun, 15 Oct 2023 01:34:11 +0000
Message-ID: <260839.rc1359699258@nixpkgs.nixlore.dev>
In-Reply-To: <260839.patch.e15c2d78d944@nixpkgs.nixlore.dev>
References: <260839@nixpkgs.nixlore.dev> <260839.patch.e15c2d78d944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260839#discussion_r1359699258
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/wireplumber.nix b/pkgs/development/libraries/pipewire/wireplumber.nix
> @@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
>      owner = "pipewire";
>      repo = "wireplumber";
>      rev = version;
> -    sha256 = "sha256-PKS+WErdZuSU4jrFHQcRbnZIHlnlv06R6ZxIAIBptko=";
> +    sha256 = "sha256-VwzpPAVfoaV47O7OjXtPQj5s8zfH5rkB22Pdlg7u5Fg=";

```suggestion
    hash = "sha256-VwzpPAVfoaV47O7OjXtPQj5s8zfH5rkB22Pdlg7u5Fg=";
```
