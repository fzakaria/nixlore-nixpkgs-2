From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] directx-shader-compiler: init at 1.5.2010
Date: Sat, 21 Nov 2020 02:40:37 +0000
Message-ID: <104377.rc528057920@nixpkgs.nixlore.dev>
In-Reply-To: <104377.rc527671740@nixpkgs.nixlore.dev>
References: <104377@nixpkgs.nixlore.dev> <104377.rc527671740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104377#discussion_r528057920
X-GitHub-Login: expipiplus1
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

Sure, but is it worth the time?

I added a note to the `fetchSubmodules` line mentioning that we rely on the side effect of fetching the .git directory.
