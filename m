From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foundationdb61: 6.1.12 -> 6.1.13, fix build
Date: Tue, 23 Feb 2021 22:55:07 +0000
Message-ID: <114176.rc581449549@nixpkgs.nixlore.dev>
In-Reply-To: <114176.patch.3aa47450f1f8@nixpkgs.nixlore.dev>
References: <114176@nixpkgs.nixlore.dev> <114176.patch.3aa47450f1f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114176#discussion_r581449549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/foundationdb/default.nix b/pkgs/servers/foundationdb/default.nix
> @@ -76,13 +76,14 @@ in with builtins; {
> [...]
>      branch  = "release-6.1";
> -    sha256  = "1yh5hx6rim41m0dwhnb2pcwz67wlnk0zwvyw845d36b29gwy58ab";
> +    sha256  = "10vd694dcnh2pp91mri1m80kfbwjanhiy50c53c5ncqfa6pwvk00";
>  
>      patches = [
>        ./patches/clang-libcxx.patch
>        ./patches/suppress-clang-warnings.patch
> +      ./patches/stdexcept-6.1.patch

Is there an upstream patch we can fetch instead?
