From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashrat: init at 1.15
Date: Sat, 26 Nov 2022 01:34:41 +0000
Message-ID: <198633.rc1032722368@nixpkgs.nixlore.dev>
In-Reply-To: <198633.rc1032607009@nixpkgs.nixlore.dev>
References: <198633@nixpkgs.nixlore.dev> <198633.rc1032607009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198633#discussion_r1032722368
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hashrat/default.nix b/pkgs/tools/security/hashrat/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ColumPaget";
> +    repo = "Hashrat";
> +    rev = "v${version}";
> +    hash = "sha256-+3IPCJS++7CE0ZrJb62LCRrAn2J4uCF3a1oOzDoOW0w=";
> +  };
> +
> +  configureFlags = [ "--enable-xattr" ];

Fix right now.
