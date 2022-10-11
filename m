From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python3-msrplib: init at 0.20.1
Date: Tue, 11 Oct 2022 21:12:24 +0000
Message-ID: <188018.rc992783055@nixpkgs.nixlore.dev>
In-Reply-To: <188018.patch.daa501d061e7@nixpkgs.nixlore.dev>
References: <188018@nixpkgs.nixlore.dev> <188018.patch.daa501d061e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188018#discussion_r992783055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-msrplib/default.nix b/pkgs/development/python-modules/python3-msrplib/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-rjkg6iRvnokNikd2UAyngKuS2tkeKmGdu4Uvw5lvcys=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    python3-application
> +    python3-eventlib
> +    python3-gnutls

The names of these packages including this one is not very great. The python3 should be stripped in all of them but the package name is really with python3. sigh https://github.com/AGProjects/python3-msrplib/blob/master/setup.py#L7
