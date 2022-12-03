From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mip: init at 1.14.1
Date: Sat, 03 Dec 2022 15:07:11 +0000
Message-ID: <197222.rc1038789740@nixpkgs.nixlore.dev>
In-Reply-To: <197222.patch.a9b5e5ea44bf@nixpkgs.nixlore.dev>
References: <197222@nixpkgs.nixlore.dev> <197222.patch.a9b5e5ea44bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197222#discussion_r1038789740
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mip/default.nix b/pkgs/development/python-modules/mip/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  pname = "mip";
> +  version = "1.14.1";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "6efa66e6f529d797dbbff4b0d4bc7bd22840ed51ec494cf0173a050c6f8ec353";

Can this be a SRI hash?
