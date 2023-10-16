From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-music: use system electron
Date: Mon, 16 Oct 2023 17:33:31 +0000
Message-ID: <260995.rc1361029789@nixpkgs.nixlore.dev>
In-Reply-To: <260995.patch.1451ba6dfe08@nixpkgs.nixlore.dev>
References: <260995@nixpkgs.nixlore.dev> <260995.patch.1451ba6dfe08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260995#discussion_r1361029789
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
> @@ -1,44 +1,88 @@
> [...]
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "youtube-music";
> +      exec = "youtube-music %u";
> +      icon = "youtube-music";
> +      desktopName = "Youtube Music";
> +      startupWMClass = "Youtube Music";
> +      comment = meta.description;

Changing meta shouldn't trigger a rebuild.
