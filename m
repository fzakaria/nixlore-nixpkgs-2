From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minigalaxy: init at 1.1.0
Date: Sun, 02 Jan 2022 15:51:12 +0000
Message-ID: <151136.rc777226397@nixpkgs.nixlore.dev>
In-Reply-To: <151136.patch.74ae0ea8b794@nixpkgs.nixlore.dev>
References: <151136@nixpkgs.nixlore.dev> <151136.patch.74ae0ea8b794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151136#discussion_r777226397
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/minigalaxy/default.nix b/pkgs/applications/misc/minigalaxy/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  # Run Linux games using the Steam Runtime by using steam-run in the wrapper
> +  postFixup = ''
> +    sed -e 's#exec -a "$0"#exec -a "$0" ${steam-run-native}/bin/steam-run#' -i $out/bin/minigalaxy
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://sharkwouter.github.io/minigalaxy/";

```suggestion
    homepage = "https://sharkwouter.github.io/minigalaxy/";
    changelog = "https://github.com/sharkwouter/minigalaxy/blob/${version}/CHANGELOG.md";
```
