From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] backgroundremover: init at 0.2.1
Date: Tue, 23 May 2023 12:15:49 +0000
Message-ID: <231950.rc1202204424@nixpkgs.nixlore.dev>
In-Reply-To: <231950.rc1195456156@nixpkgs.nixlore.dev>
References: <231950@nixpkgs.nixlore.dev> <231950.rc1195456156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231950#discussion_r1202204424
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backgroundremover/default.nix b/pkgs/development/python-modules/backgroundremover/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    waitress
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description =
> +      "BackgroundRemover is a command line tool to remove background from image and video, made by nadermx to power https://BackgroundRemoverAI.com";

I think you have it the wrong way round — if it's both, keep it as is, but add a `toPythonApplication` line in all-packages.nix.  Please make the changes in the commits that add each package.
