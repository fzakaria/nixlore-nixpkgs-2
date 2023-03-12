From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-desktop: fix opening orca screen reader settings from kde systemsettings and kcmshell5 in kcm_access kcm
Date: Sun, 12 Mar 2023 23:52:49 +0000
Message-ID: <219498.rc1133345225@nixpkgs.nixlore.dev>
In-Reply-To: <219498.r1336107377@nixpkgs.nixlore.dev>
References: <219498@nixpkgs.nixlore.dev> <219498.r1336107377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219498#discussion_r1133345225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/systemsettings.nix b/pkgs/desktops/plasma-5/systemsettings.nix
> @@ -19,11 +19,12 @@
>  , kirigami2
>  , kcrash
>  , plasma-workspace
> +, wrapGAppsHook # needed for orca screen reader settings

```suggestion
, wrapGAppsHook
```
