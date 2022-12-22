From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.emborg: init at 1.34
Date: Thu, 22 Dec 2022 21:13:07 +0000
Message-ID: <207188.rc1055854599@nixpkgs.nixlore.dev>
In-Reply-To: <207188.patch.af1c088addbb@nixpkgs.nixlore.dev>
References: <207188@nixpkgs.nixlore.dev> <207188.patch.af1c088addbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207188#discussion_r1055854599
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parametrize-from-file/default.nix b/pkgs/development/python-modules/parametrize-from-file/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    sha256 = "1c91j869n2vplvhawxc1sv8km8l53bhlxhhms43fyjsqvy351v5j";
> +  };
> +
> +  format = "flit";
> +  pythonImportsCheck = [ "parametrize_from_file" ];
> +
> +  checkInputs = [
> +    coveralls

Please patch coverage out this doesn't add value for us.
