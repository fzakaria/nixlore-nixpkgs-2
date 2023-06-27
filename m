From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] new python population genetics modules
Date: Tue, 27 Jun 2023 21:08:56 +0000
Message-ID: <240183.rc1244362507@nixpkgs.nixlore.dev>
In-Reply-To: <240183.patch.646d7c14cfd7@nixpkgs.nixlore.dev>
References: <240183@nixpkgs.nixlore.dev> <240183.patch.646d7c14cfd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240183#discussion_r1244362507
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/msprime/default.nix b/pkgs/development/python-modules/msprime/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "msprime";
> +  version = "1.2.0";
> +  format = "pyproject";
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "60025ad9fd30d827a72ae6e760b6cff07a1d0e169b2c1da1024cb0fc23e4a7aa";

same as above
