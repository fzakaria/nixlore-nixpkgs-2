From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow-wifi: init at 0-unstable-2024-07-25
Date: Sat, 01 Feb 2025 15:57:20 +0000
Message-ID: <259584.rc1938297140@nixpkgs.nixlore.dev>
In-Reply-To: <259584.rc1923657799@nixpkgs.nixlore.dev>
References: <259584@nixpkgs.nixlore.dev> <259584.rc1923657799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259584#discussion_r1938297140
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sparrow-wifi/package.nix b/pkgs/by-name/sp/sparrow-wifi/package.nix
> @@ -0,0 +1,179 @@
> [...]
> +    maintainers = with lib.maintainers; [ dsuetin ];
> +    platforms = lib.platforms.linux;
> +  };
> +in
> +python3.pkgs.buildPythonApplication {
> +  pname = "sparrow-wifi";
> +  version = "0-unstable-2024-07-25";
> +  format = "other";

Done, I thought that it will default to setuptools, but `false` does indeed default to `other`.
