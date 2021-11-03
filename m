From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Wed, 03 Nov 2021 15:40:27 +0000
Message-ID: <144253.rc742073077@nixpkgs.nixlore.dev>
In-Reply-To: <144253.patch.21ca2dec9ffc@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.patch.21ca2dec9ffc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r742073077
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -1,21 +1,26 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "pyscf";
>      repo = pname;
> -    rev = "f6c9c6654dd9609c5e467a1edd5c2c076f793acc";
> -    sha256  = "0xbwkjxxysfpqz72qn6n4a0zr2h6sprbcal8j7kzymh7swjy117w";
> +    rev = "v${version}";
> +    sha256  = "J6t/Oq7WE5wz2aefok5c47CeiP2DskLF//JWGNzgRpw=";

This looks like a base64-encoded sha256. Would probably be worth changing to the SRI rep: ``hash = "sha256-..."`
