From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages: Add pyocclient and dash bootstrap components
Date: Tue, 11 Jul 2023 21:09:14 +0000
Message-ID: <177038.rc1260285111@nixpkgs.nixlore.dev>
In-Reply-To: <177038.patch.3a98ddbaaff2@nixpkgs.nixlore.dev>
References: <177038@nixpkgs.nixlore.dev> <177038.patch.3a98ddbaaff2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177038#discussion_r1260285111
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyocclient/default.nix b/pkgs/development/python-modules/pyocclient/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Connect to an ownCloud instance";
> +    longDescription = ''
> +      This pure python library makes it possible to connect to an ownCloud instance and perform file, share and attribute operations.
> +    '';
> +    homepage = "https://github.com/owncloud/pyocclient/";
> +    changelog = "https://raw.githubusercontent.com/owncloud/pyocclient/master/docs/source/CHANGES.rst";

```suggestion
    changelog = "https://github.com/owncloud/pyocclient/blob/v${version}/docs/source/CHANGES.rst";
```
that renders in the browser :)
