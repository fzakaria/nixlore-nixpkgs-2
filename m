From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubiomes-viewer: init at 1.12.1
Date: Fri, 31 Dec 2021 12:29:52 +0000
Message-ID: <152918.rc776996341@nixpkgs.nixlore.dev>
In-Reply-To: <152918.patch.66370f4f12a3@nixpkgs.nixlore.dev>
References: <152918@nixpkgs.nixlore.dev> <152918.patch.66370f4f12a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152918#discussion_r776996341
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cubiomes-viewer/default.nix b/pkgs/applications/misc/cubiomes-viewer/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  desktopItems = [ (makeDesktopItem {
> +    name = pname;
> +    desktopName = "Cubiomes Viewer";
> +    exec = pname;
> +    icon = pname;
> +    categories = "Game";
> +    comment = "A graphical Minecraft seed finder and map viewer";

```suggestion
    comment = meta.description;
```
Personal preference, feel free to ignore
