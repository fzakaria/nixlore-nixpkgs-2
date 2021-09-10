From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openstackclient: init at 1.5
Date: Fri, 10 Sep 2021 16:01:31 +0000
Message-ID: <134282.rc706298872@nixpkgs.nixlore.dev>
In-Reply-To: <134282.patch.229339b78058@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev> <134282.patch.229339b78058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282#discussion_r706298872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oslo-utils/default.nix b/pkgs/development/python-modules/oslo-utils/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "oslo-utils";
> +  version = "4.9.2";
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "oslo.utils";

```suggestion
    pname = "oslo.utils";
    inherit version;
```
