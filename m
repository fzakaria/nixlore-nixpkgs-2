From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cura: 4.7.1 -> 4.8.0
Date: Thu, 26 Nov 2020 06:59:17 +0000
Message-ID: <103941.rc530808136@nixpkgs.nixlore.dev>
In-Reply-To: <103941.patch.7769e4629b54@nixpkgs.nixlore.dev>
References: <103941@nixpkgs.nixlore.dev> <103941.patch.7769e4629b54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103941#discussion_r530808136
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynest2d/default.nix b/pkgs/development/python-modules/pynest2d/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "pynest2d";
> +    rev = version;
> +    sha256 = "18dn92vgr4gvf9scfh93yg9bwrhdjvq62di08rpi7pqjrrvq2nvp";
> +  };
> +
> +  disabled = pythonOlder "3.5.0";
> +
> +  buildInputs = [ python3 ];

not needed
