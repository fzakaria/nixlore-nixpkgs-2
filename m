From: "septem9er" <septem9er@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] altgraph: init at 0.17.3
Date: Mon, 10 Jul 2023 08:41:40 +0000
Message-ID: <224856.rc1257919380@nixpkgs.nixlore.dev>
In-Reply-To: <224856.rc1241826601@nixpkgs.nixlore.dev>
References: <224856@nixpkgs.nixlore.dev> <224856.rc1241826601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224856#discussion_r1257919380
X-GitHub-Login: septem9er
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/altgraph/default.nix b/pkgs/development/python-modules/altgraph/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "ad33358114df7c9416cdb8fa1eaa5852166c505118717021c6a8c7c7abbd03dd";
> +  };
> +
> +  doCheck = false;

I disabled the tests by mistake. I removed the line, the package still builds fine.
