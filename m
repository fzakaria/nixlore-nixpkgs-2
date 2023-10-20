From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geticons: init at 1.2.2
Date: Fri, 20 Oct 2023 07:38:42 +0000
Message-ID: <260642.rc1366593250@nixpkgs.nixlore.dev>
In-Reply-To: <260642.patch.05a5de5c1939@nixpkgs.nixlore.dev>
References: <260642@nixpkgs.nixlore.dev> <260642.patch.05a5de5c1939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260642#discussion_r1366593250
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geticons/package.nix b/pkgs/by-name/ge/geticons/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  cargoHash = "sha256-Znwni7uMnG9cpZbztUMY1j73K+XrDLv5zyNEZDoxWg4=";
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = with lib; {
> +    description = "CLI utility to get icons for apps on your system or other generic icons by name";
> +    homepage = "https://git.sr.ht/~zethra/geticons";
> +    license = with licenses; [ gpl3Only ];

Cargo.toml seems to indicate GPL-3.0-or-later?
