From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.memtrace: init at 0.2.2
Date: Wed, 07 Jun 2023 08:33:03 +0000
Message-ID: <236273.rc1221153019@nixpkgs.nixlore.dev>
In-Reply-To: <236273.patch.305025880693@nixpkgs.nixlore.dev>
References: <236273@nixpkgs.nixlore.dev> <236273.patch.305025880693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236273#discussion_r1221153019
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/memtrace/default.nix b/pkgs/development/ocaml-modules/memtrace/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "janestreet";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-y/Xz04CMFfRIzrDzGot16zEQsBMNc4J5s/q0VERcj04=";
> +  };
> +
> +  duneVersion = "3";

```suggestion
  minimalOCamlVersion = "4.11";
```
