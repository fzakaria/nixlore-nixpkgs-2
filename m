From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydrive2: init at 1.10.0
Date: Sun, 23 Jan 2022 05:38:54 +0000
Message-ID: <156195.rc790224323@nixpkgs.nixlore.dev>
In-Reply-To: <156195.rc790213714@nixpkgs.nixlore.dev>
References: <156195@nixpkgs.nixlore.dev> <156195.rc790213714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156195#discussion_r790224323
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydrive2/default.nix b/pkgs/development/python-modules/pydrive2/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "pydrive2" ];
> +
> +  meta = {
> +    description = "Google Drive API Python wrapper library. Maintained fork of PyDrive.";
> +    homepage = "https://github.com/iterative/PyDrive2";
> +    license = lib.licenses.asl20;

@SuperSandro2000 Thanks! I've fixed it.
