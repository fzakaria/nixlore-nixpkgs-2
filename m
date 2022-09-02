From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Fri, 02 Sep 2022 05:40:59 +0000
Message-ID: <188272.rc961305217@nixpkgs.nixlore.dev>
In-Reply-To: <188272.rc958460985@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.rc958460985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r961305217
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomod2nix/update.py b/pkgs/development/tools/gomod2nix/update.py
> @@ -0,0 +1,64 @@
> [...]
> +
> +
> +if __name__ == "__main__":
> +
> +    pkg_dir = os.path.dirname(os.path.abspath(__file__))
> +    nixpkgs_dir = os.path.abspath(os.path.join(pkg_dir, "../../../../"))
> +
> +    builder_dir = os.path.join(nixpkgs_dir, "pkgs/build-support/go/gomod2nix")

The script has been ported to bash.
