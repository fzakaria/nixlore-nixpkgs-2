From: "evax" <evax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pandas-datareader: init at 0.9.0
Date: Mon, 02 Nov 2020 10:27:23 +0000
Message-ID: <102458.rc515875507@nixpkgs.nixlore.dev>
In-Reply-To: <102458.rc515868101@nixpkgs.nixlore.dev>
References: <102458@nixpkgs.nixlore.dev> <102458.rc515868101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102458#discussion_r515875507
X-GitHub-Login: evax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas-datareader/default.nix b/pkgs/development/python-modules/pandas-datareader/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "b2cbc1e16a6ab9ff1ed167ae2ea92839beab9a20823bd00bdfb78155fa04f891";
> +  };
> +
> +  # Tests are trying to load data over the network
> +  doCheck = false;

Could you please point me to an example or some documentation?
