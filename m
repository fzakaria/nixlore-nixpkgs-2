From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] standardnotes: fix for 3.5.11
Date: Sat, 23 Jan 2021 12:14:37 +0000
Message-ID: <110531.rc563145681@nixpkgs.nixlore.dev>
In-Reply-To: <110531.patch.2d5a07ce4652@nixpkgs.nixlore.dev>
References: <110531@nixpkgs.nixlore.dev> <110531.patch.2d5a07ce4652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110531#discussion_r563145681
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/standardnotes/default.nix b/pkgs/applications/editors/standardnotes/default.nix
> @@ -1,5 +1,5 @@
>  { lib, stdenv, appimageTools, autoPatchelfHook, desktop-file-utils
> -  , fetchurl, runtimeShell }:
> +  , fetchurl, runtimeShell, libsecret, gtk3, gsettings-desktop-schemas }:

```suggestion
, fetchurl, runtimeShell, libsecret, gtk3, gsettings-desktop-schemas }:
```
