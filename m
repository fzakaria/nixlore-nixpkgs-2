From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.invocations: init at 2.6.0
Date: Sun, 27 Mar 2022 20:42:19 +0000
Message-ID: <165911.rc835959922@nixpkgs.nixlore.dev>
In-Reply-To: <165911.rc835889011@nixpkgs.nixlore.dev>
References: <165911@nixpkgs.nixlore.dev> <165911.rc835889011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165911#discussion_r835959922
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/releases/default.nix b/pkgs/development/python-modules/releases/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "semantic_version<2.7" "semantic_version"
> +  '';
> +
> +  propagatedBuildInputs = [ semantic-version sphinx ];
> +
> +  # No tests...

Addressed in https://github.com/NixOS/nixpkgs/commit/82761fb688373e2ca6f08b1f4e718a4f5859eaba and https://github.com/NixOS/nixpkgs/commit/5e7bced95e9e0114653435528c1cdb8e03d48491.
