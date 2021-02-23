From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fiblary3: init at 0.1.12
Date: Tue, 23 Feb 2021 22:57:50 +0000
Message-ID: <114049.rc581450974@nixpkgs.nixlore.dev>
In-Reply-To: <114049.rc581432127@nixpkgs.nixlore.dev>
References: <114049@nixpkgs.nixlore.dev> <114049.rc581432127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114049#discussion_r581450974
X-GitHub-Login: graham33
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

It's mentioned in [requirements.txt](https://github.com/pbalogh77/fiblary/blob/master/requirements.txt) and the build fails without it.  I don't think it's actually used unfortunately.
