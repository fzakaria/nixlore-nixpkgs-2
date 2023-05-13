From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shikane: init at 0.2.0
Date: Sat, 13 May 2023 03:54:30 +0000
Message-ID: <229224.rc1192911744@nixpkgs.nixlore.dev>
In-Reply-To: <229224.rc1192598140@nixpkgs.nixlore.dev>
References: <229224@nixpkgs.nixlore.dev> <229224.rc1192598140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229224#discussion_r1192911744
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/shikane/default.nix b/pkgs/tools/wayland/shikane/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    hash = "sha256-S55elFZQT234fKlISFi21QJtnf2yB0O2u2vSNFhzgBg=";
> +  };
> +
> +  cargoHash = "sha256-4wisXVaZa2GBFKywl48beQgg4c+lawL3L/837ZU1Y94=";
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +    bash

I didn't know this, thanks.
