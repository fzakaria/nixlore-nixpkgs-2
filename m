From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ena: 2.8.3 -> 2.8.6 and fix build against Linux 6.3
Date: Sat, 27 May 2023 11:53:33 +0000
Message-ID: <234388.rc1207909225@nixpkgs.nixlore.dev>
In-Reply-To: <234388.patch.d915eb8adfee@nixpkgs.nixlore.dev>
References: <234388@nixpkgs.nixlore.dev> <234388.patch.d915eb8adfee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234388#discussion_r1207909225
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
> @@ -1,16 +1,33 @@
> [...]
>    name = "ena-${version}-${kernel.version}";
>  
>    src = fetchFromGitHub {
>      owner = "amzn";
>      repo = "amzn-drivers";
>      rev = "ena_linux_${version}";
> -    sha256 = "sha256-Z5BCqqC4FNKHqpocJ6CsHwhh5sszj5QfxiN6+Dkaqek=";
> +    sha256 = "sha256-clRu+ecK/Je0kvlAAm6qCJqMyvZv0C88YIGDImhRhKA=";

```suggestion
    hash = "sha256-clRu+ecK/Je0kvlAAm6qCJqMyvZv0C88YIGDImhRhKA=";
```
