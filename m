From: "LudovicoPiero" <LudovicoPiero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicati: 2.0.6.3 -> 2.0.7.1
Date: Mon, 14 Aug 2023 21:53:22 +0000
Message-ID: <249144.rc1294004722@nixpkgs.nixlore.dev>
In-Reply-To: <249144.patch.95f63c3207ef@nixpkgs.nixlore.dev>
References: <249144@nixpkgs.nixlore.dev> <249144.patch.95f63c3207ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249144#discussion_r1294004722
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/duplicati/default.nix b/pkgs/tools/backup/duplicati/default.nix
> @@ -2,13 +2,13 @@
> [...]
>    channel = "beta";
> -  build_date = "2021-06-17";
> +  build_date = "2023-05-25";
>  
>    src = fetchzip {
>      url = "https://github.com/duplicati/duplicati/releases/download/v${version}-${version}_${channel}_${build_date}/duplicati-${version}_${channel}_${build_date}.zip";
> -    sha256 = "sha256-usMwlmer6rLgP46wGVkaAIocUW4MjuEpVWdX7rRcghg=";
> +    sha256 = "sha256-isPmRC6N+gEZgvJ0bgeFf5kOQJsicZOsGnT+CAGgg+U=";

```suggestion
    hash = "sha256-isPmRC6N+gEZgvJ0bgeFf5kOQJsicZOsGnT+CAGgg+U=";
```
