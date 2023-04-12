From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.invoicegenerator: init at 1.1.0
Date: Wed, 12 Apr 2023 15:38:24 +0000
Message-ID: <225872.rc1164314644@nixpkgs.nixlore.dev>
In-Reply-To: <225872.rc1164251173@nixpkgs.nixlore.dev>
References: <225872@nixpkgs.nixlore.dev> <225872.rc1164251173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225872#discussion_r1164314644
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/invoicegenerator/default.nix b/pkgs/development/python-modules/invoicegenerator/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    hash = "sha256-NrsDeABxaKaEF7RdPH3Kj0eyzgm087qgv0otiyGkYgQ=";
> +  };
> +
> +  # Remove dependency: qrplatba
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "\"qrplatba>=0.3.3\"," ""
> +  '';

The feature is not nessesary fro the package, it is also missing in the current master branch. Same with (xml unittest)
