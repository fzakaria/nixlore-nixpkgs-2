From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.pysmartapp, python3Packages.pysmartthings, python3Packages.smhi, python3Packages.homeconnect
Date: Thu, 15 Apr 2021 19:13:34 +0000
Message-ID: <119555.rc614327941@nixpkgs.nixlore.dev>
In-Reply-To: <119555@nixpkgs.nixlore.dev>
References: <119555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119555#discussion_r614327941
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/homeconnect/default.nix b/pkgs/development/python-modules/homeconnect/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  propagatedBuildInputs = [
> +  ];
> +
> +  doCheck = true;
> +  pythonImportsCheck = [ "homeconnect" ];
> +
> +  meta = with lib; {
> +    description = "Python library to control Shelly";

That looks like you copied the description from `aioshelly`. Please fix this.
