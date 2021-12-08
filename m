From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.meross-iot: init at 0.4.3.0
Date: Wed, 08 Dec 2021 10:07:06 +0000
Message-ID: <148771.rc764720215@nixpkgs.nixlore.dev>
In-Reply-To: <148771.rc762731434@nixpkgs.nixlore.dev>
References: <148771@nixpkgs.nixlore.dev> <148771.rc762731434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148771#discussion_r764720215
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-json-report/default.nix b/pkgs/development/python-modules/pytest-json-report/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "numirias";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-OS9ASUp9iJ12Ovr931RQU/DHEAXqbgcRMCBP4h+GAhk=";
> +  };
> +
> +  buildInputs = [

Was requested several times the past to put it in `buildInputs` instead of `propagatedBuildInputs`. Was, as far was I remember, required to break circular dependencies with pytest.

It could be that my knowledge is outdated.
