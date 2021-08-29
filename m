From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] session-desktop-appimage: init at 1.7.1
Date: Sun, 29 Aug 2021 03:07:29 +0000
Message-ID: <135831.rc697947512@nixpkgs.nixlore.dev>
In-Reply-To: <135831.patch.132593e33437@nixpkgs.nixlore.dev>
References: <135831@nixpkgs.nixlore.dev> <135831.patch.132593e33437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135831#discussion_r697947512
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/session-desktop-appimage/default.nix b/pkgs/applications/networking/instant-messengers/session-desktop-appimage/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +, appimageTools
> +}:
> +
> +let
> +  version = "1.6.11";
> +in
> +appimageTools.wrapType2 {
> +  name = "session-desktop-appimage";

```suggestion
  name = "session-desktop-appimage-${version}";
```
