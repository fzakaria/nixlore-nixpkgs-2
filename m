From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] backblaze-b2: 2.1.0 -> 2.4.0
Date: Sun, 02 May 2021 08:44:36 +0000
Message-ID: <121250.rc624657005@nixpkgs.nixlore.dev>
In-Reply-To: <121250.rc624036476@nixpkgs.nixlore.dev>
References: <121250@nixpkgs.nixlore.dev> <121250.rc624036476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121250#discussion_r624657005
X-GitHub-Login: vojta001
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

I'll change it. How do it recognize the preferred variant next time?
