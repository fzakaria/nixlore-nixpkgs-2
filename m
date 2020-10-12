From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Mon, 12 Oct 2020 00:51:54 +0000
Message-ID: <100120.rc502990849@nixpkgs.nixlore.dev>
In-Reply-To: <100120.r506237437@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev> <100120.r506237437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r502990849
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cpupower/gui.nix b/pkgs/os-specific/linux/cpupower/gui.nix
> @@ -0,0 +1,69 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "vagnum08";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1rrzlcmspill7qivv3bg8v810ppj4wxa9jcf2ddrjqcbq4lfxayk";
> +  };
> +
> +  nativeBuildInputs = [

u will need python3 as a nativeBuildInputs for the patchShebangs below
