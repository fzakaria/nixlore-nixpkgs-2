From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] searxng: unstable-2023-06-26 -> unstable-2023-07-19, freeze version
Date: Thu, 20 Jul 2023 12:25:55 +0000
Message-ID: <244473.rc1269387371@nixpkgs.nixlore.dev>
In-Reply-To: <244473.patch.c6b3caa1fdd8@nixpkgs.nixlore.dev>
References: <244473@nixpkgs.nixlore.dev> <244473.patch.c6b3caa1fdd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244473#discussion_r1269387371
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/searxng/default.nix b/pkgs/servers/web-apps/searxng/default.nix
> @@ -3,24 +3,40 @@
> [...]
> +  version = "unstable-2023-07-19";
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;
> -    rev = "da7c30291dcf53cc5b3d98f9aada5615cd1593a9";
> -    sha256 = "sha256-kbNw/YgcBZNkmn2nmsnEnc9Y8MJg3zGFdW1x9GIo+dM=";
> +    rev = commit;

```suggestion
    rev = "a446dea1bb492eac417de9a900fae7cdf94aeec0";
```
