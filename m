From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maestral-qt: 1.1.0 -> 1.2.0
Date: Wed, 16 Sep 2020 19:04:06 +0000
Message-ID: <98113.rc489679531@nixpkgs.nixlore.dev>
In-Reply-To: <98113.patch.97db1e3795a7@nixpkgs.nixlore.dev>
References: <98113@nixpkgs.nixlore.dev> <98113.patch.97db1e3795a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98113#discussion_r489679531
X-GitHub-Login: FRidh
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

Why are the tests disabled? Include a comment in the expression explaining why the tests are disabled.
