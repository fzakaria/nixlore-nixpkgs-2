From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] backblaze-b2: 2.1.0 -> 2.4.0
Date: Fri, 30 Apr 2021 17:14:53 +0000
Message-ID: <121250.rc624036476@nixpkgs.nixlore.dev>
In-Reply-To: <121250.patch.937778051f4a@nixpkgs.nixlore.dev>
References: <121250@nixpkgs.nixlore.dev> <121250.patch.937778051f4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121250#discussion_r624036476
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/backblaze-b2/default.nix b/pkgs/development/tools/backblaze-b2/default.nix
> @@ -2,20 +2,30 @@
> [...]
>      phx-class-registry
>      setuptools
> +    docutils
> +    rst2ansi
> +  ];
> +
> +  nativeBuildInputs = with python3Packages; [
> +    setuptools_scm

setuptools-scm
