From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comitium: init at 1.8.1
Date: Fri, 08 Apr 2022 18:19:14 +0000
Message-ID: <162740.rc846375576@nixpkgs.nixlore.dev>
In-Reply-To: <162740.patch.5b0c78ba8313@nixpkgs.nixlore.dev>
References: <162740@nixpkgs.nixlore.dev> <162740.patch.5b0c78ba8313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162740#discussion_r846375576
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/comitium/default.nix b/pkgs/applications/networking/feedreaders/comitium/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    make COMMIT=tarball
> +  '';
> +
> +  installPhase = ''
> +    make PREFIX=$out install
> +  '';
> +
> +  doCheck = false;

Why no checks?
