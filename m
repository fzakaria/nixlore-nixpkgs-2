From: "plabadens" <plabadens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.co2signal: init at 0.4.2
Date: Thu, 20 Jan 2022 17:10:29 +0000
Message-ID: <155848.rc788975916@nixpkgs.nixlore.dev>
In-Reply-To: <155848.rc788746992@nixpkgs.nixlore.dev>
References: <155848@nixpkgs.nixlore.dev> <155848.rc788746992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155848#discussion_r788975916
X-GitHub-Login: plabadens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/co2signal/default.nix b/pkgs/development/python-modules/co2signal/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  propagatedBuildInputs = [ requests ];
> +
> +  pythonImportsCheck = [ "CO2Signal" ];
> +
> +  meta = with lib; {
> +    description = "A package to access the co2signal API ";
> +    homepage = "https://github.com/danielsjf/CO2Signal";
> +    license = licenses.gpl3;

Indeed, the `setup.py` file from the repo has version `0.4.1` and is clearly licensed under the GPLv3, while the PyPi source has version `0.4.2` and a CC license.
