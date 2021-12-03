From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpeditor: init at 6.10.1
Date: Fri, 03 Dec 2021 01:02:45 +0000
Message-ID: <148304.rc761577124@nixpkgs.nixlore.dev>
In-Reply-To: <148304.patch.4251a340e0c4@nixpkgs.nixlore.dev>
References: <148304@nixpkgs.nixlore.dev> <148304.patch.4251a340e0c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148304#discussion_r761577124
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/cpeditor/default.nix b/pkgs/applications/editors/cpeditor/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = "cpeditor";
> +    rev = version;
> +    sha256 = "sha256-yfHiTslKPRmFkSIj1WvaD4ZruL1azqjNAYbag1k2RzU=";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ cmake ninja pkg-config qt5.wrapQtAppsHook ];
> +  buildInputs = [ qt5.qtbase qt5.qttools python3 ];

I guess `python3` should go to `nativeBuildInputs`.
