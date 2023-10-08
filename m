From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeql: 2.14.5 -> 2.14.6
Date: Sun, 08 Oct 2023 05:03:01 +0000
Message-ID: <259680.rc1349627146@nixpkgs.nixlore.dev>
In-Reply-To: <259680.patch.ed8ce4327181@nixpkgs.nixlore.dev>
References: <259680@nixpkgs.nixlore.dev> <259680.patch.ed8ce4327181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259680#discussion_r1349627146
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/codeql/default.nix b/pkgs/development/tools/analysis/codeql/default.nix
> @@ -2,15 +2,15 @@
> [...]
>    dontConfigure = true;
>    dontBuild = true;
>    dontStrip = true;
>  
>    src = fetchzip {
>      url = "https://github.com/github/codeql-cli-binaries/releases/download/v${version}/codeql.zip";
> -    sha256 = "sha256-axB3BmHmyBDHxBeiwxUpSnhXpdZHfvYQkae7oW1OSzg=";
> +    sha256 = "sha256-MmVH5rB6yg5w8RsrRkiV7bfCxHgp0jw27IOmUS3fcHA=";

non-blocking
```suggestion
    hash = "sha256-MmVH5rB6yg5w8RsrRkiV7bfCxHgp0jw27IOmUS3fcHA=";
```
