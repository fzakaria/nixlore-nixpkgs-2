From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-s3-plugin-for-pytorch: init at 0.0.1-38284c8
Date: Sat, 22 Jan 2022 18:57:35 +0000
Message-ID: <152465.rc790174297@nixpkgs.nixlore.dev>
In-Reply-To: <152465.patch.835b9f2b5827@nixpkgs.nixlore.dev>
References: <152465@nixpkgs.nixlore.dev> <152465.patch.835b9f2b5827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152465#discussion_r790174297
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amazon-s3-plugin-for-pytorch/default.nix b/pkgs/development/python-modules/amazon-s3-plugin-for-pytorch/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    '';
> +
> +});
> +in
> +buildPythonPackage rec {
> +  pname = "amazon-s3-plugin-for-pytorch";
> +
> +  version = "0.0.1-38284c8"; # No official release published yet

No official pypi release or github tag yet, the `version.py` just states` 0.0.1`. Not sure what nixpkgs inclusion criteria on this is.
