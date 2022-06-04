From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jami: 20211223.2.37be4c3 -> 20220503.1550.0f35faa
Date: Sat, 04 Jun 2022 13:14:51 +0000
Message-ID: <174275.rc889529773@nixpkgs.nixlore.dev>
In-Reply-To: <174275.patch.1711b3068717@nixpkgs.nixlore.dev>
References: <174275@nixpkgs.nixlore.dev> <174275.patch.1711b3068717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174275#discussion_r889529773
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/default.nix b/pkgs/applications/networking/instant-messengers/jami/default.nix
> @@ -4,21 +4,21 @@
> [...]
>  rec {
> -  version = "20211223.2.37be4c3";
> +  version = "20220503.1550.0f35faa";
>  
>    src = fetchzip {
>      url = "https://dl.jami.net/release/tarballs/jami_${version}.tar.gz";
> -    sha256 = "1zw9azwmxr4991nq5kl527lbwlj7psrissgvrkl1kxxbfbdncbhh";
> +    sha256 = "iCmsgjgGogNjj1k0sYRqx59ZEwFZcJOeVGBNyBlcy1M=";

Sri hashes must retain their prefix.
