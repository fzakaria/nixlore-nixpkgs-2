From: "invokesus" <invokesus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzstream: init at 1.5
Date: Mon, 25 Jan 2021 14:18:38 +0000
Message-ID: <110330.rc563756264@nixpkgs.nixlore.dev>
In-Reply-To: <110330.rc562364212@nixpkgs.nixlore.dev>
References: <110330@nixpkgs.nixlore.dev> <110330.rc562364212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110330#discussion_r563756264
X-GitHub-Login: invokesus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gzstream/default.nix b/pkgs/development/libraries/gzstream/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    mkdir -p $out/{include,lib}
> +    cp gzstream.h $out/include
> +    cp libgzstream.a $out/lib
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "gztream is a small library for providing zlib functionality in a C++ iostream.";

Thanks for catching that. :)
