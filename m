From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocamlPackages.git: 3.5.0 -> 3.9.1
Date: Sun, 09 Oct 2022 08:23:35 +0000
Message-ID: <188389.rc990754330@nixpkgs.nixlore.dev>
In-Reply-To: <188389.patch.a9ff67e57bf4@nixpkgs.nixlore.dev>
References: <188389@nixpkgs.nixlore.dev> <188389.patch.a9ff67e57bf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188389#discussion_r990754330
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/decompress/default.nix b/pkgs/development/ocaml-modules/decompress/default.nix
> @@ -1,24 +1,22 @@
> [...]
>    };
>  
>    buildInputs = [ cmdliner ];
> -  propagatedBuildInputs = [ optint bigarray-compat checkseum ];
> -  checkInputs = [ alcotest bigstringaf ctypes fmt camlzip base64 ];
> +  propagatedBuildInputs = [ optint checkseum ];
> +  checkInputs = [ alcotest bigstringaf ctypes fmt camlzip base64 crowbar rresult ];
>    doCheck = lib.versionAtLeast ocaml.version "4.08";

```suggestion
  doCheck = true;
```
