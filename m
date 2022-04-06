From: "Samyak2" <Samyak2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] toipe: init at 0.3.1
Date: Wed, 06 Apr 2022 18:26:38 +0000
Message-ID: <167146.rc844259153@nixpkgs.nixlore.dev>
In-Reply-To: <167146.rc843212274@nixpkgs.nixlore.dev>
References: <167146@nixpkgs.nixlore.dev> <167146.rc843212274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167146#discussion_r844259153
X-GitHub-Login: Samyak2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/toipe/default.nix b/pkgs/applications/misc/toipe/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-/vO5ABMldw3soh7mscjhN5TAZOcs+iMTaMxcdMmV0Xo=";
> +  };
> +
> +  cargoSha256 = "sha256-AsRQ8kvDy1cH4/kaFAoU7en3dzDiG1T+O+4r6PKa0hM=";
> +
> +  meta = with lib; {
> +    description = "Trusty terminal typing tester";

I chose "trusty" (in order of importance):
- to make the sentence an alliteration
- to signify that it is reliable (whatever that means of a typing test app)
- because it has "rust" in it
