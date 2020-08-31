From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Home assistant plugins: pysqueezebox and yeelight
Date: Mon, 31 Aug 2020 23:27:20 +0000
Message-ID: <96689.rc480471066@nixpkgs.nixlore.dev>
In-Reply-To: <96689.rc479879921@nixpkgs.nixlore.dev>
References: <96689@nixpkgs.nixlore.dev> <96689.rc479879921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96689#discussion_r480471066
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yeelight/default.nix b/pkgs/development/python-modules/yeelight/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "0.5.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "8d49846f0cede1e312cbcd1d0e44c42073910bbcadb31b87ce2a7d24dea3af38";
> +  };
> +
> +  propagatedBuildInputs = [ future enum-compat ];

that's fine then, although upstream should correctly package their own package
