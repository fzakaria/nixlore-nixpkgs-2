From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rich-rst: init at 1.1.5
Date: Tue, 01 Mar 2022 13:48:28 +0000
Message-ID: <162321.rc816783173@nixpkgs.nixlore.dev>
In-Reply-To: <162321.rc816674830@nixpkgs.nixlore.dev>
References: <162321@nixpkgs.nixlore.dev> <162321.rc816674830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162321#discussion_r816783173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rich-rst/default.nix b/pkgs/development/python-modules/rich-rst/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "wasi-master";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0g1whhw07jgy46a1x85pd23gs356j1cc229wqf5j3x4r11kin6i5";
> +  };
> +
> +  propagatedBuildInputs = [ docutils rich ];

yeah, this should be doCheck
