From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: Mimic upstream install script
Date: Thu, 19 Nov 2020 08:22:46 +0000
Message-ID: <104190.rc526671908@nixpkgs.nixlore.dev>
In-Reply-To: <104190.patch.b36416898954@nixpkgs.nixlore.dev>
References: <104190@nixpkgs.nixlore.dev> <104190.patch.b36416898954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104190#discussion_r526671908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/default.nix b/pkgs/development/interpreters/clojure/default.nix
> @@ -14,22 +14,30 @@ stdenv.mkDerivation rec {
> [...]
> +
> +      echo "Installing libs into $clojure_lib_dir"
> +      install -Dm644 deps.edn "$clojure_lib_dir/deps.edn"
> +      install -Dm644 example-deps.edn "$clojure_lib_dir/example-deps.edn"
> +      install -Dm644 exec.jar "$clojure_lib_dir/libexec/exec.jar"
> +      install -Dm644 clojure-tools-${version}.jar "$clojure_lib_dir/libexec/clojure-tools-${version}.jar"
> +
> +

```suggestion

```
