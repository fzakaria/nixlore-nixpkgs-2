From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fiblary3: init at 0.1.12
Date: Tue, 23 Feb 2021 22:21:00 +0000
Message-ID: <114049.rc581432127@nixpkgs.nixlore.dev>
In-Reply-To: <114049.r596850369@nixpkgs.nixlore.dev>
References: <114049@nixpkgs.nixlore.dev> <114049.r596850369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114049#discussion_r581432127
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fiblary3/default.nix b/pkgs/development/python-modules/fiblary3/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "ab666088d1996e1cc510ff91c9ff00ac14c7304d327d478ad948b3ea0c27668e";
> +  };
> +
> +  nativeBuildInputs = [
> +    sphinx

`sphinx` is used to build the documentation. Is it really a build requirement?
