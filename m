From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zynaddsubfx: use zyn-fusion as default gui module
Date: Thu, 07 Jan 2021 17:00:58 +0000
Message-ID: <91674.rc553457193@nixpkgs.nixlore.dev>
In-Reply-To: <91674.rc553338817@nixpkgs.nixlore.dev>
References: <91674@nixpkgs.nixlore.dev> <91674.rc553338817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91674#discussion_r553457193
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zynaddsubfx/mruby-zest.nix b/pkgs/applications/audio/zynaddsubfx/mruby-zest.nix
> @@ -0,0 +1,114 @@
> [...]
> +    owner = pname;
> +    repo = "${pname}-build";
> +    rev = version;
> +    sha256 = "0fxljrgamgz2rm85mclixs00b0f2yf109jc369039n1vf0l5m57d";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ bison git python2 rake ruby ];

I don't think so, but I will try again to see.
