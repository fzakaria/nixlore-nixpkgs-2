From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fuse3: 3.11.0 -> 3.16.2
Date: Wed, 20 Sep 2023 15:19:09 +0000
Message-ID: <256312.rc1331796668@nixpkgs.nixlore.dev>
In-Reply-To: <256312.patch.dd4f12ef27f0@nixpkgs.nixlore.dev>
References: <256312@nixpkgs.nixlore.dev> <256312.patch.dd4f12ef27f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256312#discussion_r1331796668
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
> @@ -17,7 +17,7 @@ in stdenv.mkDerivation rec {
>      owner = "libfuse";
>      repo = "libfuse";
>      rev = "${pname}-${version}";
> -    sha256 = sha256Hash;
> +    hash = hash;

```suggestion
    inherit hash;
```
