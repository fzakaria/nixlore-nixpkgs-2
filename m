From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eunomia-cc: init at 1.0.11
Date: Tue, 03 Oct 2023 09:17:36 +0000
Message-ID: <212119.rc1343784868@nixpkgs.nixlore.dev>
In-Reply-To: <212119.r1654737203@nixpkgs.nixlore.dev>
References: <212119@nixpkgs.nixlore.dev> <212119.r1654737203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212119#discussion_r1343784868
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix b/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +        cp libbpf/src/* $out/include/bpf
> +        mkdir -p $out/bin
> +        cp src/bpftool $out/bin
> +      '';
> +    };
> +
> +  vmlinux = stdenv.mkDerivation
> +    {

Another indentation preference:

```suggestion
  vmlinux = stdenv.mkDerivation {
```
