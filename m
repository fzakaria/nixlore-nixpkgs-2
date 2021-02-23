From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.directories: init at 0.2
Date: Tue, 23 Feb 2021 08:42:25 +0000
Message-ID: <114038.rc580853395@nixpkgs.nixlore.dev>
In-Reply-To: <114038.patch.33e5a09cb6f1@nixpkgs.nixlore.dev>
References: <114038@nixpkgs.nixlore.dev> <114038.patch.33e5a09cb6f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114038#discussion_r580853395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/directories/default.nix b/pkgs/development/ocaml-modules/directories/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0s7ginh0g0fhw8xf9v58cx99a8q9jqsf4i0p134m5qzf84qpjwff";
> +  };
> +
> +  buildInputs =
> +    lib.optional (stdenv.hostPlatform.isWindows or stdenv.hostPlatform.isCygwin)
> +    ctypes;

```suggestion
  buildInputs = lib.optional (stdenv.hostPlatform.isWindows or stdenv.hostPlatform.isCygwin) ctypes;
```
