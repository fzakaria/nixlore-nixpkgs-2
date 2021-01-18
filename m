From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tempita: fix sources location
Date: Mon, 18 Jan 2021 10:59:16 +0000
Message-ID: <93719.rc559482630@nixpkgs.nixlore.dev>
In-Reply-To: <93719.patch.ead2d71ef546@nixpkgs.nixlore.dev>
References: <93719@nixpkgs.nixlore.dev> <93719.patch.ead2d71ef546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93719#discussion_r559482630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tempita/default.nix b/pkgs/development/python-modules/tempita/default.nix
> @@ -1,20 +1,28 @@
> [...]
> +  # so we need to run this step manually before the build phase.
> +  preBuild = lib.optionalString isPy3k ''
> +    2to3 -w -n .
> +  '';
> +
>    meta = {
> -    homepage = "https://github.com/gjhiggins/tempita";
> +    homepage = "https://bitbucket.org/ianb/tempita";

That link is also dead.
