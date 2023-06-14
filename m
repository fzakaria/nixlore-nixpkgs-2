From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-tuna: init at 1.9.6
Date: Wed, 14 Jun 2023 20:42:11 +0000
Message-ID: <237813.rc1230146591@nixpkgs.nixlore.dev>
In-Reply-To: <237813.rc1230109371@nixpkgs.nixlore.dev>
References: <237813@nixpkgs.nixlore.dev> <237813.rc1230109371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237813#discussion_r1230146591
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-tuna/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-tuna/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  dontWrapQtApps = true;
> +
> +  meta = with lib; {
> +    description = "Song information plugin for obs-studio";
> +    homepage = "https://github.com/univrsal/tuna";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ shortcord ];

This means there should essentially be two commits in this order:

1. `maintainers: add shortcord`
2. `obs-tuna: init at 1.9.6`
