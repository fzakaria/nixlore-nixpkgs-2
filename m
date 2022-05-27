From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6.wrapQtAppsHook: remove dependencies: qtbase qtwayland
Date: Fri, 27 May 2022 15:39:02 +0000
Message-ID: <174946.rc883730594@nixpkgs.nixlore.dev>
In-Reply-To: <174946.patch.e9128a3436da@nixpkgs.nixlore.dev>
References: <174946@nixpkgs.nixlore.dev> <174946.patch.e9128a3436da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174946#discussion_r883730594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
> @@ -85,7 +85,7 @@ let
>  
>        wrapQtAppsHook = makeSetupHook
>          {

```suggestion
      wrapQtAppsHook = makeSetupHook {
```
