From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waycheck: init at 0.1.3
Date: Mon, 09 Oct 2023 09:01:05 +0000
Message-ID: <257821.rc1350032489@nixpkgs.nixlore.dev>
In-Reply-To: <257821.rc1340724352@nixpkgs.nixlore.dev>
References: <257821@nixpkgs.nixlore.dev> <257821.rc1340724352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257821#discussion_r1350032489
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waycheck/package.nix b/pkgs/by-name/wa/waycheck/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config
> +    wrapGAppsHook
> +    qt6.wrapQtAppsHook

Thanks, I've done it :)
