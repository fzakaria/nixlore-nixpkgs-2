From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Tue, 19 Oct 2021 07:58:02 +0000
Message-ID: <141883.rc731593345@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.4bdf5c54820e@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.4bdf5c54820e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r731593345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  version = "6.2.0";
> +
> +  src = fetchurl {
> +    url = "https://download.qt.io/official_releases/QtForPython/${pname}/${pnameCamel}-${version}-src/pyside-setup-opensource-src-${version}.tar.xz";
> +    sha256 = "/tIQtmISmVUzLSYJqQC1uGQxMBNORoI3GyapumB0DQE=";
> +  };
> +
> +  srcShiboken = fetchurl {

This should be in the let in.
