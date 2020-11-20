From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] directx-shader-compiler: init at 1.5.2010
Date: Fri, 20 Nov 2020 12:53:29 +0000
Message-ID: <104377.rc527671740@nixpkgs.nixlore.dev>
In-Reply-To: <104377.patch.cb43266d22d6@nixpkgs.nixlore.dev>
References: <104377@nixpkgs.nixlore.dev> <104377.patch.cb43266d22d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104377#discussion_r527671740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/directx-shader-compiler/default.nix b/pkgs/tools/graphics/directx-shader-compiler/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    owner = "Microsoft";
> +    repo = "DirectXShaderCompiler";
> +    rev = "b640fa4ba4afb8eb9f15b4a34ab5187c7d94de97";
> +    sha256 = "0ccfy1bfp0cm0pq63ri4yl1sr3fdn1a526bsnakg4bl6z4fwrnnj";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ cmake git python3 ];

Why is git required? Does it need to fetch something else or does it parse a version number?
