From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bisq-desktop: Nix package improvements
Date: Sat, 21 Aug 2021 08:53:03 +0000
Message-ID: <130511.rc693327380@nixpkgs.nixlore.dev>
In-Reply-To: <130511.patch.1405110f5692@nixpkgs.nixlore.dev>
References: <130511@nixpkgs.nixlore.dev> <130511.patch.1405110f5692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130511#discussion_r693327380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bisq-desktop/default.nix b/pkgs/applications/blockchains/bisq-desktop/default.nix
> @@ -8,70 +8,67 @@
> [...]
> 
>    desktopItems = [
>      (makeDesktopItem {
>        name = "Bisq";
>        exec = "bisq-desktop";
>        icon = "bisq";
> -      desktopName = "Bisq";
> +      desktopName = "Bisq ${version}";

```suggestion
      desktopName = "Bisq;
```
