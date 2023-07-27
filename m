From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cloud-sql-proxy: 1.31.2 -> 2.6.0
Date: Thu, 27 Jul 2023 16:29:03 +0000
Message-ID: <243947.rc1276538152@nixpkgs.nixlore.dev>
In-Reply-To: <243947.patch.14a23314a49f@nixpkgs.nixlore.dev>
References: <243947@nixpkgs.nixlore.dev> <243947.patch.14a23314a49f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243947#discussion_r1276538152
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cloud-sql-proxy/default.nix b/pkgs/tools/misc/cloud-sql-proxy/default.nix
> @@ -1,29 +1,32 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "GoogleCloudPlatform";
> -    repo = "cloudsql-proxy";
> +    repo = "cloud-sql-proxy";
>      rev = "v${version}";
> -    sha256 = "sha256-wlMwl1S9WKtCoruKhMVK1197/3/OWhvvXTT1tH/yPlI=";
> +    sha256 = "sha256-/mXaNRTRIBIPUHY/MOHpGmpB8wBp18wwftn/EdmoffQ=";

```suggestion
    hash = "sha256-/mXaNRTRIBIPUHY/MOHpGmpB8wBp18wwftn/EdmoffQ=";
```
since we are already updating this we might as well ^^
