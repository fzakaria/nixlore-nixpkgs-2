From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openstackclient: init at 1.5
Date: Tue, 07 Sep 2021 18:27:38 +0000
Message-ID: <134282.rc703737605@nixpkgs.nixlore.dev>
In-Reply-To: <134282.patch.d49dbc18b61c@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev> <134282.patch.d49dbc18b61c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282#discussion_r703737605
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-novaclient/default.nix b/pkgs/development/python-modules/python-novaclient/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  version = "17.5.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0zzfkd6gjr5knzf43fnpzgdjkbabw0a5z5ppq9b6wcxifjdgx83s";
> +  };
> +
> +  postPatch = ''

remove `postPatch`
