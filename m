From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oelint-adv: init at 3.25.0, pythonPackages.oelint-parser: init at 2.11.3
Date: Sun, 24 Sep 2023 11:51:54 +0000
Message-ID: <256990.rc1335167674@nixpkgs.nixlore.dev>
In-Reply-To: <256990.patch.b96541c710fe@nixpkgs.nixlore.dev>
References: <256990@nixpkgs.nixlore.dev> <256990.patch.b96541c710fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256990#discussion_r1335167674
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oe/oelint-adv/package.nix b/pkgs/by-name/oe/oelint-adv/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    inherit version;
> +    pname = "oelint_adv";
> +    hash = "sha256-dhTS2DZ7Usb1jgBv9Wm86w8CCMt64aHyBrxucLZUQjs=";
> +  };
> +
> +  nativeBuildInputs = with python3.pkgs; [
> +    pip
> +  ];

Are you sure this is necessary?
