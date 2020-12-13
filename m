From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] directx-shader-compiler: init at 1.5.2010
Date: Sun, 13 Dec 2020 16:27:04 +0000
Message-ID: <104377.rc541957588@nixpkgs.nixlore.dev>
In-Reply-To: <104377.rc527672882@nixpkgs.nixlore.dev>
References: <104377@nixpkgs.nixlore.dev> <104377.rc527672882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104377#discussion_r541957588
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/directx-shader-compiler/default.nix b/pkgs/tools/graphics/directx-shader-compiler/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  outputs = [ "out" "dev" ];
> +
> +  src = fetchFromGitHub {
> +    owner = "Microsoft";
> +    repo = "DirectXShaderCompiler";
> +    rev = "b640fa4ba4afb8eb9f15b4a34ab5187c7d94de97";
> +    sha256 = "0ccfy1bfp0cm0pq63ri4yl1sr3fdn1a526bsnakg4bl6z4fwrnnj";
> +    fetchSubmodules = true;

I'm not going to do that. It's potentially a whole bunch of yak-shaving for little benefit.
