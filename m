From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tachidesk: init at 0.6.6
Date: Sun, 26 Jun 2022 11:56:37 +0000
Message-ID: <179114.rc906802934@nixpkgs.nixlore.dev>
In-Reply-To: <179114.r1019413432@nixpkgs.nixlore.dev>
References: <179114@nixpkgs.nixlore.dev> <179114.r1019413432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179114#discussion_r906802934
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tachidesk/default.nix b/pkgs/servers/tachidesk/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "0.6.3";
> +
> +  src = fetchurl {
> +    url = "https://github.com/Suwayomi/Tachidesk-Server/releases/download/v${version}/Tachidesk-Server-v${version}-r1100.jar";
> +    hash = "sha256-A/93Tslq3NYYPAlIxos6tPNEDYddd+MOx6Zj+WMfHh4=";
> +    executable = true;
> +  };
> +  inherit jre;

wth is this jre here?
