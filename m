From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add pythonPackages.csv-diff and dependencies
Date: Mon, 22 Nov 2021 13:18:32 +0000
Message-ID: <146990.rc754269210@nixpkgs.nixlore.dev>
In-Reply-To: <146990.patch.dcd6a48987af@nixpkgs.nixlore.dev>
References: <146990@nixpkgs.nixlore.dev> <146990.patch.dcd6a48987af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146990#discussion_r754269210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/csv-diff/default.nix b/pkgs/development/python-modules/csv-diff/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "1.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1skbaxgn72qlpl8pmmmihpzlb28rvks78wwi9yydhzf6j9wi357z";
> +  };
> +
> +  checkInputs = [

checkInputs normally goes after propagatedBuildInputs.
