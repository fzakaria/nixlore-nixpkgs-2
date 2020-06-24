From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k4dirstat: init at 3.2.1
Date: Wed, 24 Jun 2020 11:04:14 +0000
Message-ID: <91345.rc444815848@nixpkgs.nixlore.dev>
In-Reply-To: <91345.patch.b5b84be95bc0@nixpkgs.nixlore.dev>
References: <91345@nixpkgs.nixlore.dev> <91345.patch.b5b84be95bc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91345#discussion_r444815848
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/k4dirstat/default.nix b/pkgs/applications/misc/k4dirstat/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  meta = {
> +    license = with lib.licenses; [ gpl2 ];
> +    description = "A small utility program that sums up disk usage for directory trees";
> +    maintainers = [ lib.maintainers.raboof ];
> +  };
> +  nativeBuildInputs = [ extra-cmake-modules kdoctools kxmlgui ];
> +  buildInputs = [ kiconthemes kio kjobwidgets ];
> +  propagatedBuildInputs = [ ];

This defaults to being empty, no? You can just remove it.
