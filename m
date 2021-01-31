From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dufte: 0.2.9 -> 0.2.12
Date: Sun, 31 Jan 2021 17:17:08 +0000
Message-ID: <111354.rc567456119@nixpkgs.nixlore.dev>
In-Reply-To: <111354.rc567325528@nixpkgs.nixlore.dev>
References: <111354@nixpkgs.nixlore.dev> <111354.rc567325528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111354#discussion_r567456119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dufte/default.nix b/pkgs/development/python-modules/dufte/default.nix
> @@ -34,6 +34,10 @@ buildPythonPackage rec {
>    '';
>    checkInputs = [ pytestCheckHook ];
>    pythonImportsCheck = [ "dufte" ];
> +  pytestFlagsArray = [
> +    # we don't have the "exdown" package (yet)

Already did it so whatever.
