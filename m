From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.metawear: init at 1.0.8
Date: Wed, 21 Jun 2023 17:14:51 +0000
Message-ID: <238630.rc1237337037@nixpkgs.nixlore.dev>
In-Reply-To: <238630.rc1235445649@nixpkgs.nixlore.dev>
References: <238630@nixpkgs.nixlore.dev> <238630.rc1235445649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238630#discussion_r1237337037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metawear/default.nix b/pkgs/development/python-modules/metawear/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-gNEI6P6GslNd1DzFwCFndVIfUvSTPYollGdqkZhQ4Y8=";
> +  };
> +
> +  nativeBuildInputs = [
> +    gcc11

Whats the actual error? Why are they vendoring nlohman json?
