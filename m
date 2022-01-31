From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pynut2: init at 2.1.2
Date: Mon, 31 Jan 2022 19:46:09 +0000
Message-ID: <145204.rc796009160@nixpkgs.nixlore.dev>
In-Reply-To: <145204.patch.5de528e88866@nixpkgs.nixlore.dev>
References: <145204@nixpkgs.nixlore.dev> <145204.patch.5de528e88866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145204#discussion_r796009160
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynut2/default.nix b/pkgs/development/python-modules/pynut2/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  #checkInputs = [
> +  #  pytestCheckHook
> +  #];
> +
> +  pythonImportsCheck = [ "pynut2.nut2" ];
> +
> +  meta = with lib; {
> +    description = "API overhaul of PyNUT, a Python library to allow communication with NUT (Network UPS Tools) servers.";

No period: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes
