From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber: init at 2020-09-23
Date: Fri, 25 Sep 2020 06:14:59 +0000
Message-ID: <98630.rc494769049@nixpkgs.nixlore.dev>
In-Reply-To: <98630.rc494759509@nixpkgs.nixlore.dev>
References: <98630@nixpkgs.nixlore.dev> <98630.rc494759509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98630#discussion_r494769049
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/amber/default.nix b/pkgs/tools/graphics/amber/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +  prePatch = ''
> +    cp -r ${glslang}/ third_party/glslang
> +    cp -r ${lodepng}/ third_party/lodepng
> +    cp -r ${shaderc}/ third_party/shaderc
> +    cp -r ${spirv-tools}/ third_party/spirv-tools
> +    cp -r ${spirv-headers}/ third_party/spirv-headers
> +    chmod u+w -R third_party

Thanks for the review!
The CMake patching of nix wants to write in there :)
