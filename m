From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imantics: init at 0.1.12
Date: Wed, 25 Nov 2020 05:16:28 +0000
Message-ID: <102442.rc530113317@nixpkgs.nixlore.dev>
In-Reply-To: <102442.rc530039877@nixpkgs.nixlore.dev>
References: <102442@nixpkgs.nixlore.dev> <102442.rc530039877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102442#discussion_r530113317
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imantics/default.nix b/pkgs/development/python-modules/imantics/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "'opencv-python>=3'," ""
> +  '';
> +
> +  doCheck = False;
> +
> +  meta = with stdenv.lib; {

This should not be an issue as i have imported lib on top of the package.
