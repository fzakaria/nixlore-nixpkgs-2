From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bpf update: bcc remove linux kernel dep + devendor libbpf again, bpftrace 0.13.0 -> 0.14.0 + remove kernel dep, pahole 1.20 -> 1.22 + remove submodule, libbpf revert 0.6.0 -> 0.5.0 (unusable)
Date: Sat, 04 Dec 2021 08:54:09 +0000
Message-ID: <148535.rc762403696@nixpkgs.nixlore.dev>
In-Reply-To: <148535.patch.78a4ea51e418@nixpkgs.nixlore.dev>
References: <148535@nixpkgs.nixlore.dev> <148535.patch.78a4ea51e418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148535#discussion_r762403696
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libbpf/default.nix b/pkgs/os-specific/linux/libbpf/default.nix
> @@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
>      description = "Upstream mirror of libbpf";
>      homepage    = "https://github.com/libbpf/libbpf";
>      license     = with licenses; [ lgpl21 /* or */ bsd2 ];
> -    maintainers = with maintainers; [ thoughtpolice vcunat saschagrunert ];
> +    maintainers = with maintainers; [ thoughtpolice vcunat ];

```suggestion
    maintainers = with maintainers; [ thoughtpolice vcunat saschagrunert ];
```
