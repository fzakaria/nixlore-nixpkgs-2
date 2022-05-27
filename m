From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmrpflash: init at 0.9.16
Date: Fri, 27 May 2022 23:22:32 +0000
Message-ID: <167028.rc884027790@nixpkgs.nixlore.dev>
In-Reply-To: <167028.patch.9d792ec3afb0@nixpkgs.nixlore.dev>
References: <167028@nixpkgs.nixlore.dev> <167028.patch.9d792ec3afb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167028#discussion_r884027790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/nmrpflash/default.nix b/pkgs/development/embedded/nmrpflash/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev    = "v${version}";
> +    sha256 = "sha256-0nqdbXf1syUe7o5hoNIKLruKxkNaUsGolfZzoQY15j4==";
> +  };
> +
> +  nativeBuildInputs = [ git pkg-config ];
> +  buildInputs = [ libnl libpcap ];
> +
> +  PREFIX="$$out";

```suggestion
  PREFIX = "${placeholder "out"};
```
