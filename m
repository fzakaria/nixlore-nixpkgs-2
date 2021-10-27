From: "iAmMrinal0" <iAmMrinal0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gping: 1.2.1 -> 1.2.6
Date: Wed, 27 Oct 2021 11:44:29 +0000
Message-ID: <143124.rc737380632@nixpkgs.nixlore.dev>
In-Reply-To: <143124.rc737375984@nixpkgs.nixlore.dev>
References: <143124@nixpkgs.nixlore.dev> <143124.rc737375984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143124#discussion_r737380632
X-GitHub-Login: iAmMrinal0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gping/default.nix b/pkgs/tools/networking/gping/default.nix
> @@ -7,16 +7,16 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "orf";
> -    repo = "gping";
> -    rev = "v${version}";
> -    sha256 = "sha256-lApm1JLXNjDKLj6zj25OaZDVp7lLW3qyrDsvJrudl8I=";
> +    repo = pname;
> +    rev = "${pname}-v${version}";

any particular reason to use this format? I see a lot of packages are using `${pname}-${version}` or similar and `pname` for where repo is the same.
