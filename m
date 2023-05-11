From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.crc: init at 4.2.0
Date: Thu, 11 May 2023 16:41:49 +0000
Message-ID: <231156.rc1191445043@nixpkgs.nixlore.dev>
In-Reply-To: <231156.rc1190649819@nixpkgs.nixlore.dev>
References: <231156@nixpkgs.nixlore.dev> <231156.rc1190649819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231156#discussion_r1191445043
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crc/default.nix b/pkgs/development/python-modules/crc/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "4.2.0";
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-W1ElEk1127TSXsEHvaU/32zapdY8dH82CWdBNY9r2j4=";
> +  };
> +

Small formatting nit, I'm using the formatting from [treex/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/treex/default.nix) (which I followed as a pyproject example.)

Let me know if one-line single-deps should use line breaks as you've suggested here, I'm unclear.
