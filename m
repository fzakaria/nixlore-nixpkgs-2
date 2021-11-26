From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Fri, 26 Nov 2021 12:19:26 +0000
Message-ID: <147036.rc757456925@nixpkgs.nixlore.dev>
In-Reply-To: <147036.patch.d82ad375116c@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev> <147036.patch.d82ad375116c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#discussion_r757456925
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-home-client/default.nix b/pkgs/development/python-modules/json-home-client/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  propagatedBuildInputs = [
> +    typing-extensions
> +    uri-template
> +  ];
> +
> +  pythonImportsCheck = [ "${pname}" ];

```suggestion
  pythonImportsCheck = [ "json_home_client" ];
```
normalisation normally breaks this.
