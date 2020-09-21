From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maestral-qt: 1.1.0 -> 1.2.0
Date: Mon, 21 Sep 2020 12:26:38 +0000
Message-ID: <98113.rc492002632@nixpkgs.nixlore.dev>
In-Reply-To: <98113.rc489679531@nixpkgs.nixlore.dev>
References: <98113@nixpkgs.nixlore.dev> <98113.rc489679531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98113#discussion_r492002632
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbus-next/default.nix b/pkgs/development/python-modules/dbus-next/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "dbus_next";
> +    sha256 = "sha256-GxlCv/zIyaW9aDQlffInpV7ijgfdQT6tgt3SMRVlI2M=";
> +  };
> +
> +  doCheck = false;

The PyPi tarball just didn't include the required files, but pulling for GitHub seems to fix it.
