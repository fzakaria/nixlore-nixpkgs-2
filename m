From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] htmldoc: fix darwin build
Date: Sat, 23 Jul 2022 19:15:34 +0000
Message-ID: <178725.rc928155973@nixpkgs.nixlore.dev>
In-Reply-To: <178725.patch.03eab1aeb955@nixpkgs.nixlore.dev>
References: <178725@nixpkgs.nixlore.dev> <178725.patch.03eab1aeb955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178725#discussion_r928155973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/htmldoc/default.nix b/pkgs/tools/typesetting/htmldoc/default.nix
> @@ -1,11 +1,11 @@
> [...]
>  
>  stdenv.mkDerivation rec {
>    pname = "htmldoc";
>    version = "1.9.16";
>    src = fetchFromGitHub {
>      owner = "michaelrsweet";
> -    repo = "htmldoc";
> +    repo = pname;

```suggestion
    repo = "htmldoc";
```
