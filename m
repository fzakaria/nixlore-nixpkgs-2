From: "HollowMan6" <HollowMan6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-pdf: 0.1.5 -> 0.1.6
Date: Sat, 20 May 2023 07:30:13 +0000
Message-ID: <232225.rc1199573798@nixpkgs.nixlore.dev>
In-Reply-To: <232225.rc1199543020@nixpkgs.nixlore.dev>
References: <232225@nixpkgs.nixlore.dev> <232225.rc1199543020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232225#discussion_r1199573798
X-GitHub-Login: HollowMan6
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

Unfortunately, this is needed to resolve the build error, because of the code here: https://github.com/mdrokz/auto_generate_cdp/blob/ae311b29a14c2e8380c40221e8b44e143979a311/src/lib.rs#L116
