From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rnp: init at 0.15.1
Date: Sat, 05 Jun 2021 23:13:37 +0000
Message-ID: <118744.rc646047090@nixpkgs.nixlore.dev>
In-Reply-To: <118744.patch.bb2d32cab8ed@nixpkgs.nixlore.dev>
References: <118744@nixpkgs.nixlore.dev> <118744.patch.bb2d32cab8ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118744#discussion_r646047090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rnp/default.nix b/pkgs/tools/security/rnp/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rnpgp";
> +    repo = "rnp";
> +    rev = "v${version}";
> +    sha256 = "1l7y99rcss5w24lil6nqwr0dzh2jvq0qxmdvq7j5yx3fdssd5xsv";
> +  };
> +
> +  buildInputs = [ zlib bzip2 json_c botan2 gtest python3 gnupg ];

check only inputs should be moved to checkInputs.
