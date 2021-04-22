From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esbuild: init at v0.11.12
Date: Thu, 22 Apr 2021 00:01:31 +0000
Message-ID: <120121.rc617971798@nixpkgs.nixlore.dev>
In-Reply-To: <120121.patch.c679b92a2246@nixpkgs.nixlore.dev>
References: <120121@nixpkgs.nixlore.dev> <120121.patch.c679b92a2246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120121#discussion_r617971798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/esbuild/default.nix b/pkgs/development/web/esbuild/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "esbuild";
> +  version = "0.11.12";
> +
> +  src = fetchFromGitHub {
> +    owner = "evanw";
> +    repo = "${pname}";

```suggestion
    repo = pname;
```
