From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add (pybktree and) umi_tools
Date: Thu, 21 Sep 2023 23:25:51 +0000
Message-ID: <197920.rc1333693173@nixpkgs.nixlore.dev>
In-Reply-To: <197920.patch.0de0359de52b@nixpkgs.nixlore.dev>
References: <197920@nixpkgs.nixlore.dev> <197920.patch.0de0359de52b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197920#discussion_r1333693173
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/umi_tools/default.nix b/pkgs/development/python-modules/umi_tools/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    extension = "tar.gz";
> +    hash = "sha256-BEYPDjD8ftIn/hrVESbNHL3bFQLUeWzpjXrGHyUJ1B8=";
> +  };
> +
> +  nativeBuildInputs = [ gcc zlib ];

Should zlib be in nativeBuildInputs, instead of buildInputs?
