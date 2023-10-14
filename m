From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-zstd: init at 0.1.1
Date: Sat, 14 Oct 2023 14:27:59 +0000
Message-ID: <261035.rc1359408941@nixpkgs.nixlore.dev>
In-Reply-To: <261035.patch.dff9e5f8f6a4@nixpkgs.nixlore.dev>
References: <261035@nixpkgs.nixlore.dev> <261035.patch.dff9e5f8f6a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261035#discussion_r1359408941
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guile-zstd/package.nix b/pkgs/by-name/gu/guile-zstd/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  propagatedBuildInputs = [ zstd ];
> +  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
> +
> +  doCheck = !stdenv.isDarwin;
> +
> +  meta = with lib; {
> +    description =
> +      "Guile-zstd is a GNU Guile library providing bindings to zstd";

```suggestion
    description = "A GNU Guile library providing bindings to zstd";
```
