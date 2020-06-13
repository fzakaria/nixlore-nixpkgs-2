From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kristall: init at 0.2
Date: Sat, 13 Jun 2020 14:08:22 +0000
Message-ID: <90226.rc439741832@nixpkgs.nixlore.dev>
In-Reply-To: <90226.patch.f330b6925834@nixpkgs.nixlore.dev>
References: <90226@nixpkgs.nixlore.dev> <90226.patch.f330b6925834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90226#discussion_r439741832
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/kristall/default.nix b/pkgs/applications/networking/browsers/kristall/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "MasterQ32";
> +    repo = "kristall";
> +    rev = "V" + version;
> +    sha256 = "08k3rg0sa91ra0nzla5rw806nnncnyvq1s7k09k5i74fvcsnpqyp";
> +  };
> +
> +  nativeBuildInputs = [ qmake wrapQtAppsHook ];

Neither of these inputs are required if you use the Qt mkDerivation.
