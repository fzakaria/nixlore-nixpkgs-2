From: "mxmlnkn" <mxmlnkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Thu, 07 Sep 2023 17:56:29 +0000
Message-ID: <253711.rc1318948498@nixpkgs.nixlore.dev>
In-Reply-To: <253711.rc1318794212@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev> <253711.rc1318794212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#discussion_r1318948498
X-GitHub-Login: mxmlnkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ratarmount/default.nix b/pkgs/development/python-modules/ratarmount/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  disabled = !isPy3k;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "3fea7487e2ae3acba73ec5db470c73021af55dc12a3234311de1e6036f7ea434";
> +  };
> +
> +  propagatedBuildInputs = [ indexed_bzip2 indexed_gzip indexed_zstd fusepy lzmaffi python-xz rapidgzip rarfile ratarmountcore ];

No problem. Thank you for the review!
