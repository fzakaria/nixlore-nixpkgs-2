From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Sun, 18 Jun 2023 12:53:33 +0000
Message-ID: <238378.rc1233276518@nixpkgs.nixlore.dev>
In-Reply-To: <238378@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1233276518
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/omorfi/hfst-python.nix b/pkgs/applications/misc/omorfi/hfst-python.nix
> @@ -0,0 +1,28 @@
> [...]
> +  hfst = pkgs.callPackage ./hfst.nix { };
> +in
> +  pkgs.python3Packages.buildPythonPackage {
> +    inherit (hfst) src;
> +    inherit (hfst) version;
> +    inherit (hfst) meta;
> +
> +    pname = "hfst-python";

Just in case: https://github.com/sikmir/nur-packages/blob/master/pkgs/linguistics/python-hfst/default.nix
