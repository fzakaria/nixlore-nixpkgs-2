From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onioncircuits: 0.5 -> 0.7
Date: Wed, 10 May 2023 08:07:07 +0000
Message-ID: <230885.rc1189513312@nixpkgs.nixlore.dev>
In-Reply-To: <230885.patch.bac1ad867fb8@nixpkgs.nixlore.dev>
References: <230885@nixpkgs.nixlore.dev> <230885.patch.bac1ad867fb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230885#discussion_r1189513312
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/onioncircuits/default.nix b/pkgs/tools/security/onioncircuits/default.nix
> @@ -1,31 +1,60 @@
> [...]
> +    sha256 = "sha256-O4tSbKBTmve4u8bXVg128RLyuxvTbU224JV8tQ+aDAQ=";
>    };
>  
> -  nativeBuildInputs = [ intltool ];
> -  buildInputs = [ gtk3 gobject-introspection ];
> -  propagatedBuildInputs =  with python3.pkgs; [ stem distutils_extra pygobject3 ];
> +  nativeBuildInputs = [
> +    distutils_extra

`distutils_extra` is undefined
