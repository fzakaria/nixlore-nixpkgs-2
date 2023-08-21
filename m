From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-displays: add optional Hyprland dependencies
Date: Mon, 21 Aug 2023 14:59:19 +0000
Message-ID: <248228.rc1300233816@nixpkgs.nixlore.dev>
In-Reply-To: <248228.rc1300191689@nixpkgs.nixlore.dev>
References: <248228@nixpkgs.nixlore.dev> <248228.rc1300191689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248228#discussion_r1300233816
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-displays/default.nix b/pkgs/applications/misc/nwg-displays/default.nix
> @@ -38,6 +40,8 @@ python310Packages.buildPythonApplication rec {
>      python310Packages.gst-python
>      python310Packages.i3ipc
>      python310Packages.pygobject3
> +  ] ++ lib.optional hyprlandSupport [

Yes, there's a flattening process happening somewhere, but like you said, it's not ok semantically. Thanks for making the change, going to validate the PR now for good hopefully
