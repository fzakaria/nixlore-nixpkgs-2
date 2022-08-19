From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kde/gear: 22.04.3 -> 22.08.0
Date: Fri, 19 Aug 2022 19:40:15 +0000
Message-ID: <187453.rc950511295@nixpkgs.nixlore.dev>
In-Reply-To: <187453.patch.48d64e9c891d@nixpkgs.nixlore.dev>
References: <187453@nixpkgs.nixlore.dev> <187453.patch.48d64e9c891d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187453#discussion_r950511295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/ksanecore.nix b/pkgs/applications/kde/ksanecore.nix
> @@ -0,0 +1,15 @@
> [...]
> +  pname = "ksanecore";
> +  meta = with lib; {
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ andrevmatos ];
> +  };
> +  nativeBuildInputs = [ extra-cmake-modules ];
> +  buildInputs = [ qtbase ki18n sane-backends ];
> +}

We should do a treewide PR where we properly format the kde files and move meta last.
