From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.datadog_trace: 0.82.0 -> 0.89.0
Date: Sun, 09 Jul 2023 23:58:42 +0000
Message-ID: <242166.rc1257571722@nixpkgs.nixlore.dev>
In-Reply-To: <242166.patch.c8bb2d35d957@nixpkgs.nixlore.dev>
References: <242166@nixpkgs.nixlore.dev> <242166.patch.c8bb2d35d957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242166#discussion_r1257571722
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/datadog_trace/default.nix b/pkgs/development/php-packages/datadog_trace/default.nix
> @@ -1,22 +1,56 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "DataDog";
>      repo = "dd-trace-php";
>      rev = version;
> -    sha256 = "sha256-QTqZRHh57mRkg0HT9qQS13emGobB0IRqM+mdImAPgtE=";
> +    hash = "sha256-wTGQV80XQsBdmTQ+xaBKtFwLO3S+//9Yli9aReXDlLA=";
> +    fetchSubmodules = true;

```suggestion
    fetchSubmodules = true;
    hash = "sha256-wTGQV80XQsBdmTQ+xaBKtFwLO3S+//9Yli9aReXDlLA=";
```
