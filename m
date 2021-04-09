From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmopolitan: init at 0.3
Date: Fri, 09 Apr 2021 17:10:01 +0000
Message-ID: <114628.rc610785007@nixpkgs.nixlore.dev>
In-Reply-To: <114628.patch.5203f119314b@nixpkgs.nixlore.dev>
References: <114628@nixpkgs.nixlore.dev> <114628.patch.5203f119314b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114628#discussion_r610785007
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cosmopolitan/default.nix b/pkgs/development/libraries/cosmopolitan/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  version = "20210320";
> +
> +  src = fetchFromGitHub {
> +    owner = "jart";
> +    repo = "cosmopolitan";
> +    rev = "9c81729008e9e29fdfdbfe3b245abaff5c35ec6e";
> +    sha256 = "sha256-Wa/GAzRsUn5rkwPq7njKCqfNbufNdU/h1T9JtUotKf8=";
> +  };

0.3's out, let's have that
```suggestion
gcc9Stdenv.mkDerivation rec {
  pname = "cosmopolitan";
  version = "0.3";

  src = fetchFromGitHub {
    owner = "jart";
    repo = "cosmopolitan";
    rev = version;
    sha256 = "sha256-OVdOObO82W6JN63OWKHaERS7y0uvgxt+WLp6Y0LsmJk=";
  };
```
