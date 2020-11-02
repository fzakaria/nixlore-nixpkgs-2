From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pandas-datareader: init at 0.9.0
Date: Mon, 02 Nov 2020 10:15:36 +0000
Message-ID: <102458.rc515868309@nixpkgs.nixlore.dev>
In-Reply-To: <102458.patch.14944b130643@nixpkgs.nixlore.dev>
References: <102458@nixpkgs.nixlore.dev> <102458.patch.14944b130643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102458#discussion_r515868309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas-datareader/default.nix b/pkgs/development/python-modules/pandas-datareader/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [ pandas lxml requests ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Up to date remote data access for pandas, works for multiple versions of pandas";
> +    homepage = "https://github.com/pydata/pandas-datareader";
> +    license= licenses.bsd3;

platforms?
