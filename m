From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 5.18.0 -> 5.18.1
Date: Tue, 05 Oct 2021 21:16:37 +0000
Message-ID: <140659.rc722713458@nixpkgs.nixlore.dev>
In-Reply-To: <140659.patch.d98ed0520bbc@nixpkgs.nixlore.dev>
References: <140659@nixpkgs.nixlore.dev> <140659.patch.d98ed0520bbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140659#discussion_r722713458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -25,7 +25,7 @@ let
>        else "");

This should use lib.optionalString
