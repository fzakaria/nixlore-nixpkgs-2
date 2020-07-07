From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamerpresenter: init at 0.1.1
Date: Tue, 07 Jul 2020 06:55:24 +0000
Message-ID: <92480.rc450648085@nixpkgs.nixlore.dev>
In-Reply-To: <92480.patch.e2b498ff0861@nixpkgs.nixlore.dev>
References: <92480@nixpkgs.nixlore.dev> <92480.patch.e2b498ff0861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92480#discussion_r450648085
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/beamerpresenter/default.nix b/pkgs/applications/office/beamerpresenter/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "stiglers-eponym";
> +    repo = "BeamerPresenter";
> +    rev = "v${version}";
> +    sha256 = "0j7wx3qqwhda33ig2464bi0j0a473y5p7ndy5f7f8x9cqdal1d01";
> +  };
> +
> +  enableParallelBuilding = true;

Can be removed, parallel building is used by default for `qmake`.
