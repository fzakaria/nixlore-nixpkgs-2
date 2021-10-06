From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codeql: 2.5.9 -> 2.6.2, support darwin
Date: Wed, 06 Oct 2021 22:30:24 +0000
Message-ID: <136592.rc723723134@nixpkgs.nixlore.dev>
In-Reply-To: <136592.patch.1d369f096343@nixpkgs.nixlore.dev>
References: <136592@nixpkgs.nixlore.dev> <136592.patch.1d369f096343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136592#discussion_r723723134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/codeql/default.nix b/pkgs/development/tools/analysis/codeql/default.nix
> @@ -1,26 +1,16 @@
> [...]
>    dontConfigure = true;
>    dontBuild = true;
>    dontStrip = true;
>  
>    src = fetchzip {
>      url = "https://github.com/github/codeql-cli-binaries/releases/download/v${version}/codeql.zip";
> -    sha256 = "sha256-r3Jm+VYjn0Dz4BCSbADbgTWL1owbyIXlkoj6mOmZcZk=";
> +    sha256 = "sha256:096w9w52rj854i7rmpgy99k9z9ja2dfvj2d02dnpagwd7pc6a6bl";

```suggestion
    sha256 = "096w9w52rj854i7rmpgy99k9z9ja2dfvj2d02dnpagwd7pc6a6bl";
```
