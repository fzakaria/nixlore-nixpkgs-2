From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzstream: init at 1.5
Date: Thu, 21 Jan 2021 16:08:21 +0000
Message-ID: <110330.rc562003563@nixpkgs.nixlore.dev>
In-Reply-To: <110330.patch.8d6960141862@nixpkgs.nixlore.dev>
References: <110330@nixpkgs.nixlore.dev> <110330.patch.8d6960141862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110330#discussion_r562003563
X-GitHub-Login: SuperSandro2000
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

```suggestion
    description = "gztream is a small library for providing zlib functionality in a C++ iostream.";
```
