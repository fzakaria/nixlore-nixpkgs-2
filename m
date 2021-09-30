From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lustre-v6: init at 6.103.3
Date: Thu, 30 Sep 2021 11:24:51 +0000
Message-ID: <139755.rc719310241@nixpkgs.nixlore.dev>
In-Reply-To: <139755.rc719087204@nixpkgs.nixlore.dev>
References: <139755@nixpkgs.nixlore.dev> <139755.rc719087204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139755#discussion_r719310241
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/rdbg/default.nix b/pkgs/development/ocaml-modules/rdbg/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  buildInputs = [
> +    ocaml
> +    findlib
> +    ledit
> +    num
> +    lutils

Now that it’s in `propagatedBuildInputs`, you can remove it from the `buildInputs`.
