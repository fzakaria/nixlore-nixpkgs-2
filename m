From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-pdf: 0.1.5 -> 0.1.6
Date: Sat, 20 May 2023 02:45:03 +0000
Message-ID: <232225.rc1199543020@nixpkgs.nixlore.dev>
In-Reply-To: <232225.patch.17a338a5d4fe@nixpkgs.nixlore.dev>
References: <232225@nixpkgs.nixlore.dev> <232225.patch.17a338a5d4fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232225#discussion_r1199543020
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-pdf/default.nix b/pkgs/tools/text/mdbook-pdf/default.nix
> @@ -3,23 +3,25 @@
> [...]
>    };
>  
> -  cargoHash = "sha256-mX2EKjuWM1KW8DXFdYFKQfASjdqZCW78F1twZNQQr7o=";
> +  cargoHash = "sha256-mj1heP231CWad6Uy4g9TCcDVj8f86Pf689kuePbzfBg=";
>  
>    nativeBuildInputs = [
>      pkg-config
> +    rustfmt

Normally rustfmt is optional and can be safely omitted?
