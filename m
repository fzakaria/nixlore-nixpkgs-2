From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Fri, 25 Feb 2022 15:59:04 +0000
Message-ID: <160782.rc814887869@nixpkgs.nixlore.dev>
In-Reply-To: <160782.patch.681fdf81b6e6@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev> <160782.patch.681fdf81b6e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#discussion_r814887869
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/rustdesk/default.nix b/pkgs/applications/networking/remote/rustdesk/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +  doCheck = false;
> +
> +  desktopItems = [ (makeDesktopItem {
> +    name = "rustdesk";
> +    exec = meta.mainProgram;
> +    icon = "rustdesk";
> +    desktopName = "RustDesk";
> +    comment = "Yet another remote desktop software";

This isn't a big deal at all, but i think this would be nice:
```suggestion
    comment = meta.description;
```
