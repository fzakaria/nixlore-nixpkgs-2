From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Easier avahi/geoclue/libsecret disabling
Date: Fri, 03 Dec 2021 18:50:16 +0000
Message-ID: <148257.rc762169524@nixpkgs.nixlore.dev>
In-Reply-To: <148257.rc761532993@nixpkgs.nixlore.dev>
References: <148257@nixpkgs.nixlore.dev> <148257.rc761532993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148257#discussion_r762169524
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -15,7 +15,6 @@
>  , sendEmailSupport
>  , darwin
>  , nixosTests
> -, withLibsecret ? false
>  , pkg-config, glib, libsecret

> that's what's also common for other packages

and quite ugly. It is nicer to have a boolean flag.
