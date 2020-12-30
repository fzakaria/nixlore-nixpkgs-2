From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] akonadi: add missing kaccounts deps
Date: Wed, 30 Dec 2020 20:09:00 +0000
Message-ID: <107948.rc550313662@nixpkgs.nixlore.dev>
In-Reply-To: <107948.patch.0bc5689058dd@nixpkgs.nixlore.dev>
References: <107948@nixpkgs.nixlore.dev> <107948.patch.0bc5689058dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107948#discussion_r550313662
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
> @@ -88,6 +88,7 @@ let
>        gwenview = callPackage ./gwenview.nix {};
>        incidenceeditor = callPackage ./incidenceeditor.nix {};
>        k3b = callPackage ./k3b.nix {};
> +      kaccounts-integration = callPackage ./kaccounts-integration.nix {};

This must also be added to the big `inherit` block in `mkLibsForQt5`.
