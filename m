From: "heyimnova" <heyimnova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revolt-desktop: init at 1.0.6
Date: Mon, 10 Apr 2023 16:44:52 +0000
Message-ID: <217352.rc1161885566@nixpkgs.nixlore.dev>
In-Reply-To: <217352.rc1125666506@nixpkgs.nixlore.dev>
References: <217352@nixpkgs.nixlore.dev> <217352.rc1125666506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217352#discussion_r1161885566
X-GitHub-Login: heyimnova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/revolt-desktop/default.nix b/pkgs/applications/networking/instant-messengers/revolt-desktop/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/share/{applications,${pname}}

I have fixed this and resolved the conflict with master, sorry for the delay
