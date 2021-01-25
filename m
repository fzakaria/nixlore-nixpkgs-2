From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beam-packages: move wxSupport arg up to package set, add beam_nox
Date: Mon, 25 Jan 2021 03:54:48 +0000
Message-ID: <107394.rc563449992@nixpkgs.nixlore.dev>
In-Reply-To: <107394.patch.8622e4965b5e@nixpkgs.nixlore.dev>
References: <107394@nixpkgs.nixlore.dev> <107394.patch.8622e4965b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107394#discussion_r563449992
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -21,7 +21,7 @@
>  , javacSupport ? false, javacPackages ? [ openjdk8 ]
>  , odbcSupport ? false, odbcPackages ? [ unixODBC ]
>  , withSystemd ? stdenv.isLinux # systemd support in epmd
> -, wxSupport ? true, wxPackages ? [ libGL libGLU wxGTK xorg.libX11 ]
> +, wxSupport ? defaultWxSupport, wxPackages ? [ libGL libGLU wxGTK xorg.libX11 ]

```suggestion
, wxSupport ? true, wxPackages ? [ libGL libGLU wxGTK xorg.libX11 ]
```
