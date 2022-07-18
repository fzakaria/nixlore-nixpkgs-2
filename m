From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CuteMarkEd-NG: init at unstable-2021-07-29
Date: Mon, 18 Jul 2022 10:20:52 +0000
Message-ID: <178740.rc923188253@nixpkgs.nixlore.dev>
In-Reply-To: <178740.rc914605715@nixpkgs.nixlore.dev>
References: <178740@nixpkgs.nixlore.dev> <178740.rc914605715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178740#discussion_r923188253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/cutemarked-ng/default.nix b/pkgs/applications/office/cutemarked-ng/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  version = "unstable-2021-07-29";
> +
> +  src = fetchFromGitHub {
> +    owner = "Waqar144";
> +    repo = pname;
> +    rev = "9431ac603cef23d6f29e51e18f1eeee156f5bfb3";
> +    sha256 = "sha256-BiF63o/XbnUvDBGX2lGTb2Ht589bHcc31UcyXfPhC/c=";
> +    fetchSubmodules = true;

Thats not that big and I think it is reasonable to have a patch in that size to not vendor libraries.
