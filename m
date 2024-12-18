From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quiet: init at 2.3.2
Date: Wed, 18 Dec 2024 16:04:54 +0000
Message-ID: <254839.rc1890487088@nixpkgs.nixlore.dev>
In-Reply-To: <254839.patch.923e00d5df2d@nixpkgs.nixlore.dev>
References: <254839@nixpkgs.nixlore.dev> <254839.patch.923e00d5df2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254839#discussion_r1890487088
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quiet/package.nix b/pkgs/by-name/qu/quiet/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  meta = {
> +    description = "Private, p2p alternative to Slack and Discord built on Tor & IPFS";
> +    homepage = "https://github.com/TryQuiet/quiet";
> +    changelog = "https://github.com/TryQuiet/quiet/releases/tag/@quiet/desktop@${version}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ kashw2 ];
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = [ "x86_64-linux" ];
```
Fairy certain the image only runs on that. LGTM otherwise
