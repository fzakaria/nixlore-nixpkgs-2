From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] new python population genetics modules
Date: Tue, 27 Jun 2023 21:08:35 +0000
Message-ID: <240183.rc1244362077@nixpkgs.nixlore.dev>
In-Reply-To: <240183.patch.81b55891f7d8@nixpkgs.nixlore.dev>
References: <240183@nixpkgs.nixlore.dev> <240183.patch.81b55891f7d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240183#discussion_r1244362077
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/demesdraw/default.nix b/pkgs/development/python-modules/demesdraw/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "demesdraw";
> +  version = "0.4.0";
> +  format = "pyproject";
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "9fb773fa461fdb2cabeba4c1c78e765bacf8a93e9b4fcd6ed09e1a30062e1827";

same as above
