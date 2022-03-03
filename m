From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Thu, 03 Mar 2022 13:26:19 +0000
Message-ID: <160782.rc818652856@nixpkgs.nixlore.dev>
In-Reply-To: <160782.patch.681fdf81b6e6@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev> <160782.patch.681fdf81b6e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#discussion_r818652856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/rustdesk/default.nix b/pkgs/applications/networking/remote/rustdesk/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +  desktopItems = [ (makeDesktopItem {
> +    name = "rustdesk";
> +    exec = meta.mainProgram;
> +    icon = "rustdesk";
> +    desktopName = "RustDesk";
> +    comment = meta.description;
> +    genericName = "Remote Desktop";
> +    categories = "Network";

```suggestion
    categories = ["Network"];
```
