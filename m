From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcsxcad: init at 0.6.2
Date: Tue, 11 Aug 2020 04:33:33 +0000
Message-ID: <95100.rc468320563@nixpkgs.nixlore.dev>
In-Reply-To: <95100.rc468313061@nixpkgs.nixlore.dev>
References: <95100@nixpkgs.nixlore.dev> <95100.rc468313061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95100#discussion_r468320563
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/qcsxcad/default.nix b/pkgs/applications/science/electronics/qcsxcad/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    vtkWithQt5
> +    qtbase
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Qt-GUI for CSXCAD";

I copied this verbatim from the project's description, but I agree it's very misleading. I've changed this to `"Qt library for CSXCAD"`. Better?
