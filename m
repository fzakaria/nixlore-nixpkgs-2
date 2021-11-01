From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backscrub: init at 0.3.0 (WIP)
Date: Mon, 01 Nov 2021 13:18:10 +0000
Message-ID: <144105.rc740203169@nixpkgs.nixlore.dev>
In-Reply-To: <144105.patch.c1b0bb0c5325@nixpkgs.nixlore.dev>
References: <144105@nixpkgs.nixlore.dev> <144105.patch.c1b0bb0c5325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144105#discussion_r740203169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/backscrub/default.nix b/pkgs/applications/video/backscrub/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, pkg-config
> +, opencv
> +, cmake
> +, tensorflow-lite
> +, flatbuffers
> +, abseil-cpp
> +}:
> +stdenv.mkDerivation rec{

```suggestion
}:

stdenv.mkDerivation rec{
```
