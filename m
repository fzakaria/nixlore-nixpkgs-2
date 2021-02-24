From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.directories: init at 0.2
Date: Wed, 24 Feb 2021 21:07:24 +0000
Message-ID: <114038.rc582305144@nixpkgs.nixlore.dev>
In-Reply-To: <114038.rc581883236@nixpkgs.nixlore.dev>
References: <114038@nixpkgs.nixlore.dev> <114038.rc581883236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114038#discussion_r582305144
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/directories/default.nix b/pkgs/development/ocaml-modules/directories/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ocamlpro";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0s7ginh0g0fhw8xf9v58cx99a8q9jqsf4i0p134m5qzf84qpjwff";
> +  };
> +
> +  buildInputs = lib.optional (stdenv.hostPlatform.isWindows or stdenv.hostPlatform.isCygwin) ctypes;

Makes sense.  Rebased and squashed.
