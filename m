From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subnetcalc: init at 2.4.19
Date: Sun, 24 Apr 2022 17:40:08 +0000
Message-ID: <170104.rc857157839@nixpkgs.nixlore.dev>
In-Reply-To: <170104.rc857148796@nixpkgs.nixlore.dev>
References: <170104@nixpkgs.nixlore.dev> <170104.rc857148796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170104#discussion_r857157839
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/subnetcalc/default.nix b/pkgs/tools/networking/subnetcalc/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "subnetcalc";
> +  version = "2.4.19";
> +
> +  src = fetchurl {
> +    url = "https://www.uni-due.de/~be0001/subnetcalc/download/subnetcalc-${version}.tar.xz";
> +    sha256 = "sha256-E/NavAeCx0U9oiYCEo65P6ZFA52SzVqzxSiunmAyzWc=";
> +  };

Mostly irrelevant.

Many projects use github merely to save the code, the targz links are a bonus. However, sometimes the github sources differ a bit, requiring extra tools like `autoreconfHook`.
