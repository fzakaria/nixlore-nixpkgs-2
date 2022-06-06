From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.posix-time2: init at 2.0.0
Date: Mon, 06 Jun 2022 20:26:56 +0000
Message-ID: <176575.rc890529712@nixpkgs.nixlore.dev>
In-Reply-To: <176575.rc890445974@nixpkgs.nixlore.dev>
References: <176575@nixpkgs.nixlore.dev> <176575.rc890445974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176575#discussion_r890529712
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/unix-errno/default.nix b/pkgs/development/ocaml-modules/unix-errno/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "0.6.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "xapi-project";
> +    repo = "ocaml-unix-errno";
> +    rev = version;
> +    sha256 = "sha256-t97rAogcObwVyxLneNp4wrcdx2hfdweqc7W8JMmWthk=";
> +  };

They are not identical. The released tarball has in particular correct version information.
