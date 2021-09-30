From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnomeExtensions: add patch framework and fix extensions
Date: Thu, 30 Sep 2021 19:49:33 +0000
Message-ID: <137131.rc719710879@nixpkgs.nixlore.dev>
In-Reply-To: <137131.rc717939624@nixpkgs.nixlore.dev>
References: <137131@nixpkgs.nixlore.dev> <137131.rc717939624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137131#discussion_r719710879
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
> @@ -0,0 +1,32 @@
> +{
> +  lib,
> +  ddcutil,
> +  gjs,
> +}:

I think we had this discussion more than once in the past. Until nixpkgs settles on some coding style that is enforced automatically, I will keep it like this.
