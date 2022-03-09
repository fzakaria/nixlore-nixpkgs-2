From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails: init at 2.0.0-beta.33
Date: Wed, 09 Mar 2022 15:00:18 +0000
Message-ID: <162947.rc822740915@nixpkgs.nixlore.dev>
In-Reply-To: <162947.rc822204567@nixpkgs.nixlore.dev>
References: <162947@nixpkgs.nixlore.dev> <162947.rc822204567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162947#discussion_r822740915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wails/default.nix b/pkgs/development/tools/wails/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Build applications using Go + HTML + CSS + JS";
> +    homepage = "https://wails.io";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ianmjones ];
> +    platforms = platforms.all;
> +    broken = !stdenv.isLinux;

Would also be fine for me. meta.broken is usually not set if it never worked on a platform and no one tried to get it working on it.
