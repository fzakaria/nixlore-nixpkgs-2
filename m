From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisparr: init at 2.0.0.548 + nixos/whisparr: initial commit
Date: Sun, 05 Nov 2023 20:46:07 +0000
Message-ID: <244172.rc1382643902@nixpkgs.nixlore.dev>
In-Reply-To: <244172.r1714053267@nixpkgs.nixlore.dev>
References: <244172@nixpkgs.nixlore.dev> <244172.r1714053267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244172#discussion_r1382643902
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/whisparr/default.nix b/pkgs/servers/whisparr/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Adult movie collection manager for Usenet and BitTorrent users";
> +    homepage = "https://wiki.servarr.com/en/whisparr";
> +    changelog = "https://whisparr.servarr.com/v1/update/nightly/changes";
> +    license = lib.licenses.gpl3Only;
> +    platforms = [ "aarch64-linux" "x86_64-darwin" "x86_64-linux" ];

The [installation instructions](https://wiki.servarr.com/whisparr/installation/macos) mention an aarch64-darwin build. Is there a reason it is omitted from the package?

Edit: I guess it wasn't there four months ago (when you created the PR) :sweat_smile:
