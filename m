From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Sun, 23 Jul 2023 22:00:14 +0000
Message-ID: <241537.rc1271564039@nixpkgs.nixlore.dev>
In-Reply-To: <241537.rc1265751713@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.rc1265751713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1271564039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentsne/default.nix b/pkgs/development/python-modules/opentsne/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  nativeBuildInputs = [ cython ];
> +
> +  pythonImportsCheck = [ "openTSNE" ];
> +  dontCheck = true;
> +
> +  passthru = {
> +    updateScript = nix-update-script {};
> +    tests.pytest = buildPythonPackage {

Please see https://github.com/NixOS/nixpkgs/blob/staging/pkgs/development/python-modules/constantly/default.nix for an option how I normally do it
