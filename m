From: "HollowMan6" <HollowMan6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-pdf: 0.1.5 -> 0.1.6
Date: Sat, 20 May 2023 08:00:06 +0000
Message-ID: <232225.rc1199576802@nixpkgs.nixlore.dev>
In-Reply-To: <232225.rc1199543020@nixpkgs.nixlore.dev>
References: <232225@nixpkgs.nixlore.dev> <232225.rc1199543020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232225#discussion_r1199576802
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

![Screenshot from 2023-05-20 10-58-34](https://github.com/NixOS/nixpkgs/assets/43995067/39766986-810d-4dcd-a5f4-52644f67ff9e)

Looks like we still haven't bumped the version to https://github.com/mdrokz/auto_generate_cdp/pull/8 this PR, let's keep the `rustfmt` dependency for now.
