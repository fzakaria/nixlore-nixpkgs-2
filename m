From: "kvark" <kvark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Fri, 26 Nov 2021 14:06:25 +0000
Message-ID: <147036.rc757523260@nixpkgs.nixlore.dev>
In-Reply-To: <147036.rc757456573@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev> <147036.rc757456573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#discussion_r757523260
X-GitHub-Login: kvark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-home-client/default.nix b/pkgs/development/python-modules/json-home-client/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "json_home_client";
> +  version = "1.1.1";
> +
> +  disabled = pythonOlder "3.6";
> +
> +  #TODO: Figure out why Pypi doesn't host the source package

we can, yes, but then it requires this `postPatch` step that I'd rather not have
