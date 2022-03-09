From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: init at 2022-1.0
Date: Wed, 09 Mar 2022 01:53:36 +0000
Message-ID: <163352.rc822223284@nixpkgs.nixlore.dev>
In-Reply-To: <163352.rc822188104@nixpkgs.nixlore.dev>
References: <163352@nixpkgs.nixlore.dev> <163352.rc822188104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163352#discussion_r822223284
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/irpf/default.nix b/pkgs/applications/finance/irpf/default.nix
> @@ -0,0 +1,52 @@
> +{ lib, stdenvNoCC, jdk11, makeWrapper, hicolor-icon-theme, fetchzip, fetchgit }:
> +
> +let
> +  pkgbuild = fetchgit {

Perhaps we can extract the icon from the application itself. For example the one on the splash screen

![Screenshot from 2022-03-08 21-49-42](https://user-images.githubusercontent.com/53281855/157356523-a777dc9c-0985-465a-bb1d-ccb663ce546d.png)

I've tried looking around in the main jar file, however I can only find low quality 

![logo_srf](https://user-images.githubusercontent.com/53281855/157356908-8275ad80-d61d-4166-a28e-0f77bf0682a6.gif)
