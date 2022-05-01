From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Tesseract 5 & update Tessdata to 4.1.0
Date: Sun, 01 May 2022 13:38:01 +0000
Message-ID: <170653.rc862476522@nixpkgs.nixlore.dev>
In-Reply-To: <170653.patch.92a849e613e5@nixpkgs.nixlore.dev>
References: <170653@nixpkgs.nixlore.dev> <170653.patch.92a849e613e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170653#discussion_r862476522
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tesseract/tesseract5.nix b/pkgs/applications/graphics/tesseract/tesseract5.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "tesseract";
> +    rev = version;
> +    sha256 = "sha256-B1x3wxr9Sn2rsG8AHncPTEErhDo7YtpDRxfW9ZOPWoU=";
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = [ pkg-config autoreconfHook autoconf-archive ];

Might be nicer to have one dependency per line for easier git blame in the future.
