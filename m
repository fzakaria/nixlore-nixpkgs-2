From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress: 6.0.3 -> 6.1.1
Date: Wed, 04 Jan 2023 02:33:42 +0000
Message-ID: <208529.rc1061093936@nixpkgs.nixlore.dev>
In-Reply-To: <208529.patch.fe98aa753058@nixpkgs.nixlore.dev>
References: <208529@nixpkgs.nixlore.dev> <208529.patch.fe98aa753058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208529#discussion_r1061093936
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "wordpress";
> -  version = "6.0.3";
> +  version = "6.1.1";
>  
>    src = fetchurl {
>      url = "https://wordpress.org/${pname}-${version}.tar.gz";
> -    sha256 = "sha256-eSi0qwzXoJ1wYUzi34s7QbBbwRm2hfXoyGFivhPBq5o=";
> +    sha256 = "sha256-IR6FSmm3Pd8cCHNQTH1oIaLYsEP1obVjr0bDJkD7H60=";

nit
```suggestion
    hash = "sha256-IR6FSmm3Pd8cCHNQTH1oIaLYsEP1obVjr0bDJkD7H60=";
```
