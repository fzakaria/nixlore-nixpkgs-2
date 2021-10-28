From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gping: 1.2.1 -> 1.2.6
Date: Thu, 28 Oct 2021 15:21:21 +0000
Message-ID: <143124.rc738503833@nixpkgs.nixlore.dev>
In-Reply-To: <143124.rc737375984@nixpkgs.nixlore.dev>
References: <143124@nixpkgs.nixlore.dev> <143124.rc737375984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143124#discussion_r738503833
X-GitHub-Login: SuperSandro2000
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

It doesn't really make a difference in the end and both is fine but I personally think that less substituting pname is easier to understand.
