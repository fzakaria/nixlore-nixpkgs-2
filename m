From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayland: fix build on non-Linux
Date: Thu, 01 Apr 2021 22:13:56 +0000
Message-ID: <118276.rc605974414@nixpkgs.nixlore.dev>
In-Reply-To: <118276.patch.ae758ea389ca@nixpkgs.nixlore.dev>
References: <118276@nixpkgs.nixlore.dev> <118276.patch.ae758ea389ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118276#discussion_r605974414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
> @@ -10,7 +10,8 @@
>  , libxml2
>  , wayland
>  , expat ? null # Build wayland-scanner (currently cannot be disabled as of 1.7.0)

Is this still right? Can we remove the null or replace it with a real boolean flag if it is useful?
