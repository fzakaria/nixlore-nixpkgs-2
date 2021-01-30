From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.npyscreen: init at 4.10.5
Date: Sat, 30 Jan 2021 07:11:07 +0000
Message-ID: <111157.rc567210205@nixpkgs.nixlore.dev>
In-Reply-To: <111157.rc567176796@nixpkgs.nixlore.dev>
References: <111157@nixpkgs.nixlore.dev> <111157.rc567176796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111157#discussion_r567210205
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/npyscreen/default.nix b/pkgs/development/python-modules/npyscreen/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "4.10.5";
> +
> +  src = fetchPypi {
> +   inherit pname version;
> +   sha256 = "0vhjwn0dan3zmffvh80dxb4x67jysvvf1imp6pk4dsfslpwy0bk2";
> +  };
> +
> +  doCheck = false;

Fixed
