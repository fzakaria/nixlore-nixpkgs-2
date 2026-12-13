From: "joncorv" <joncorv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmrs-gui: init at 2.3.0
Date: Sun, 13 Dec 2026 02:29:53 +0000
Message-ID: <601343.rc4901873330@nixpkgs.nixlore.dev>
In-Reply-To: <601343.rc4901812679@nixpkgs.nixlore.dev>
References: <601343@nixpkgs.nixlore.dev> <601343.rc4901812679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601343#discussion_r4901873330
X-GitHub-Login: joncorv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmrs-gui/package.nix b/pkgs/by-name/nm/nmrs-gui/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  meta = {
> +    description = "Wayland friendly Rust frontend for NetworkManager";
> +    homepage = "https://github.com/freedesktop-rs/nmrs-gui";
> +    changelog = "https://github.com/freedesktop-rs/nmrs-gui/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ johnrtitor ];

@evanwporter No. I can be left off.
