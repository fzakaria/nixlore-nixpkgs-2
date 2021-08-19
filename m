From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlykey-cli: 1.2.2 -> 1.2.5
Date: Thu, 19 Aug 2021 19:02:50 +0000
Message-ID: <134755.rc692405451@nixpkgs.nixlore.dev>
In-Reply-To: <134755.rc692334575@nixpkgs.nixlore.dev>
References: <134755@nixpkgs.nixlore.dev> <134755.rc692334575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134755#discussion_r692405451
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onlykey-solo-python/default.nix b/pkgs/development/python-modules/onlykey-solo-python/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-Mbi5So2OgeXjg4Fzg7v2gAJuh1Y7ZCYu8Lrha/7PQfY=";
> +  };
> +
> +  propagatedBuildInputs = [ click ecdsa fido2 intelhex pyserial pyusb requests ];
> +
> +  # no tests
> +  doCheck = false;

done
