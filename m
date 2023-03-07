From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2: 1.6.1 -> 1.6.2, add passthru.tests
Date: Tue, 07 Mar 2023 20:41:16 +0000
Message-ID: <219996.rc1128561431@nixpkgs.nixlore.dev>
In-Reply-To: <219996.patch.183b16eeac29@nixpkgs.nixlore.dev>
References: <219996@nixpkgs.nixlore.dev> <219996.patch.183b16eeac29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219996#discussion_r1128561431
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgit2/default.nix b/pkgs/development/libraries/libgit2/default.nix
> @@ -12,18 +12,21 @@
> [...]
> +  # also check the following packages for updates: python3Packages.pygit2 and libgit2-glib
>  
>    src = fetchFromGitHub {
>      owner = "libgit2";
>      repo = "libgit2";
>      rev = "v${version}";
> -    sha256 = "sha256-W1MawEhkOOSoAEGdi2Ay+4wRo/bBPoh1HnwUxx9wHzA=";
> +    sha256 = "sha256-XmGlh0iehQIufAPpndSkYy4EQ8vG0I6MGB+jQQpCe9k=";

```suggestion
    hash = "sha256-XmGlh0iehQIufAPpndSkYy4EQ8vG0I6MGB+jQQpCe9k=";
```
