From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangal: init at version 3.10.0
Date: Thu, 18 Aug 2022 22:11:47 +0000
Message-ID: <178002.rc949643111@nixpkgs.nixlore.dev>
In-Reply-To: <178002.rc948423333@nixpkgs.nixlore.dev>
References: <178002@nixpkgs.nixlore.dev> <178002.rc948423333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178002#discussion_r949643111
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mangal/default.nix b/pkgs/applications/misc/mangal/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  vendorSha256 = "sha256-PrslSjWkiLJiHnJFuIz2+RU7S446ahcf31nQ6GYfAhU=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''

Ok, I updated the derivation as suggested. I'm still not that expert in Nix, that's why I'm often asking for more details
