From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: 8.0.33-53.BETA -> 8.0.34-stable
Date: Tue, 18 May 2021 16:15:50 +0000
Message-ID: <123515.rc634541828@nixpkgs.nixlore.dev>
In-Reply-To: <123515.patch.720de418f70a@nixpkgs.nixlore.dev>
References: <123515@nixpkgs.nixlore.dev> <123515.patch.720de418f70a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123515#discussion_r634541828
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
> @@ -64,14 +95,10 @@ stdenv.mkDerivation rec {
>      description = "Multi-platform password manager";
>      longDescription = ''

This seems to be duplicating the `description` now that the "disclaimer" is gone (woo!) -- I think it's fair to remove it :)
