From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [DRAFT] Add 1Password-GUI with BrowserHelper & KeyringHelper-Support
Date: Tue, 20 Jul 2021 07:56:17 +0000
Message-ID: <130652.rc672893847@nixpkgs.nixlore.dev>
In-Reply-To: <130652.patch.41b5d74d6388@nixpkgs.nixlore.dev>
References: <130652@nixpkgs.nixlore.dev> <130652.patch.41b5d74d6388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130652#discussion_r672893847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
> @@ -115,4 +126,4 @@ stdenv.mkDerivation rec {
>      maintainers = with maintainers; [ timstott savannidgerinel ];
>      platforms = [ "x86_64-linux" ];
>    };
> -}
> +}

Add the final new line back.
