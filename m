From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anilibria-winmaclinux: init at 1.2.9
Date: Mon, 31 Jul 2023 13:07:07 +0000
Message-ID: <243158.rc1279269087@nixpkgs.nixlore.dev>
In-Reply-To: <243158.patch.a68a6b0b7e13@nixpkgs.nixlore.dev>
References: <243158@nixpkgs.nixlore.dev> <243158.patch.a68a6b0b7e13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243158#discussion_r1279269087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/anilibria-winmaclinux/0002-disable-version-check.patch b/pkgs/applications/video/anilibria-winmaclinux/0002-disable-version-check.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/AniLibria.pro
> ++++ b/AniLibria.pro
> +@@ -174,7 +174,7 @@ unix {
> + DEFINES += QT_DEPRECATED_WARNINGS
> + 
> + # If you need not check version remove or comment this line
> +-DEFINES += USE_VERSION_CHECK
> ++#DEFINES += USE_VERSION_CHECK

```suggestion
```
makes the files in place cleaner
