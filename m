From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] realesrgan-ncnn-vulkan: init at 0.1.3.2
Date: Fri, 31 Dec 2021 13:43:19 +0000
Message-ID: <152474.rc777007373@nixpkgs.nixlore.dev>
In-Reply-To: <152474.patch.260bdcf048b9@nixpkgs.nixlore.dev>
References: <152474@nixpkgs.nixlore.dev> <152474.patch.260bdcf048b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152474#discussion_r777007373
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix b/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "0.1.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "xinntao";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-eLAIlOl1sUxijeVPFG+NscZGxDdtrQqVkMuxhegESHk=";
> +  } + /src;

```suggestion
  };
  sourceRoot = "source/src";
```
