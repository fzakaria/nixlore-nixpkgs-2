From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vengi-tools: 0.0.24 -> 0.0.25
Date: Sat, 29 Jul 2023 19:34:12 +0000
Message-ID: <246053.rc1278375729@nixpkgs.nixlore.dev>
In-Reply-To: <246053.patch.fcc768897b8c@nixpkgs.nixlore.dev>
References: <246053@nixpkgs.nixlore.dev> <246053.patch.fcc768897b8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246053#discussion_r1278375729
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vengi-tools/default.nix b/pkgs/applications/graphics/vengi-tools/default.nix
> @@ -29,13 +29,13 @@
> [...]
> +  version = "0.0.25";
>  
>    src = fetchFromGitHub {
>      owner = "mgerhardy";
>      repo = "vengi";
>      rev = "v${version}";
> -    sha256 = "sha256-ZkO2CLSuuJcFJFBO4XS8Qec0CxxAJdzOGfFa2zy+4uI=";
> +    sha256 = "sha256-ZY0HG1BpRQV7+RzdXUhKV6JRa/1RIYmCuhnYCZapG8w=";

```suggestion
    hash = "sha256-ZY0HG1BpRQV7+RzdXUhKV6JRa/1RIYmCuhnYCZapG8w=";
```
