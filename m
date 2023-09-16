From: "ianliu" <ianliu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashprint: init at 5.7.1
Date: Sat, 16 Sep 2023 11:23:32 +0000
Message-ID: <254428.rc1327948986@nixpkgs.nixlore.dev>
In-Reply-To: <254428.rc1325083012@nixpkgs.nixlore.dev>
References: <254428@nixpkgs.nixlore.dev> <254428.rc1325083012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254428#discussion_r1327948986
X-GitHub-Login: ianliu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/flashprint/default.nix b/pkgs/applications/misc/flashprint/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-kxvqEgXlKQlfzlCqKb5o3hvop82vDsJmQDK9XOCq61g=";
> +  };
> +
> +  nativeBuildInputs = [ dpkg autoPatchelfHook wrapQtAppsHook ];
> +
> +  buildInputs = [ qtbase libGLU ];
> +
> +  installPhase = ''

Thanks!
