From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymsteams: init at 0.1.14
Date: Sat, 13 Feb 2021 20:28:17 +0000
Message-ID: <113001.rc575710084@nixpkgs.nixlore.dev>
In-Reply-To: <113001.rc575695253@nixpkgs.nixlore.dev>
References: <113001@nixpkgs.nixlore.dev> <113001.rc575695253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113001#discussion_r575710084
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymsteams/default.nix b/pkgs/development/python-modules/pymsteams/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  propagatedBuildInputs = [ requests ];
> +
> +  # Tests require network access
> +  doCheck = false;
> +  pythonImportsCheck = [ "pymsteams" ];
> +
> +  meta = with lib; {
> +    description = "Python module to interact with  Microsoft Teams";

Thanks, fixed.
