From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openstackclient: init at 1.5
Date: Fri, 10 Sep 2021 15:58:20 +0000
Message-ID: <134282.rc706296627@nixpkgs.nixlore.dev>
In-Reply-To: <134282.patch.a67e89675611@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev> <134282.patch.a67e89675611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282#discussion_r706296627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debtcollector/default.nix b/pkgs/development/python-modules/debtcollector/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0ab8ic9bk644i8134z044kpcf6pvawqf4rq4xgv1p11msbs82ybq";
> +  };
> +
> +  propagatedBuildInputs = [
> +    pbr

Belongs into nativeBuildInputs
