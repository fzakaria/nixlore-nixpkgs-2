From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.meross-iot: init at 0.4.3.0
Date: Mon, 06 Dec 2021 06:27:40 +0000
Message-ID: <148771.rc762731434@nixpkgs.nixlore.dev>
In-Reply-To: <148771.patch.3367e3c780f1@nixpkgs.nixlore.dev>
References: <148771@nixpkgs.nixlore.dev> <148771.patch.3367e3c780f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148771#discussion_r762731434
X-GitHub-Login: jonringer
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

why buildInputs for pytest?
