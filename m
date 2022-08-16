From: "csernazs" <csernazs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix pyspnego
Date: Tue, 16 Aug 2022 18:33:23 +0000
Message-ID: <186903.rc947118455@nixpkgs.nixlore.dev>
In-Reply-To: <186903.rc946776511@nixpkgs.nixlore.dev>
References: <186903@nixpkgs.nixlore.dev> <186903.rc946776511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186903#discussion_r947118455
X-GitHub-Login: csernazs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pykrb5/default.nix b/pkgs/development/python-modules/pykrb5/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "0.4.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-brDpHgRNN8s0yEuDExD0pIlR8pAtTrtluXy6xf8bImQ=";
> +  };
> +
> +  nativeBuildInputs = [ krb5Full ]; # for krb5-config

yes, fixed
