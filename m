From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.tank-utility: init at 1.4.1
Date: Tue, 23 Aug 2022 18:18:30 +0000
Message-ID: <187753.rc952971980@nixpkgs.nixlore.dev>
In-Reply-To: <187753.rc950858917@nixpkgs.nixlore.dev>
References: <187753@nixpkgs.nixlore.dev> <187753.rc950858917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187753#discussion_r952971980
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tank-utility/default.nix b/pkgs/development/python-modules/tank-utility/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-2cxAaSyreIzQzCUtiolEV7JbGFKL8Mob3337J0jlMsU=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    requests
> +    urllib3.optional-dependencies.secure

Thanks
