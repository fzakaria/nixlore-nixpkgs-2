From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayland: fix build on non-Linux
Date: Fri, 02 Apr 2021 17:17:09 +0000
Message-ID: <118276.rc606333870@nixpkgs.nixlore.dev>
In-Reply-To: <118276.rc605974414@nixpkgs.nixlore.dev>
References: <118276@nixpkgs.nixlore.dev> <118276.rc605974414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118276#discussion_r606333870
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
> @@ -10,7 +10,8 @@
>  , libxml2
>  , wayland
>  , expat ? null # Build wayland-scanner (currently cannot be disabled as of 1.7.0)

I'll try to create a follow-up PR with some other changes as this seems out of scope. I don't think the comment makes sense anymore (we need wayland-scanner and could only consider splitting wayland-scanner into a dedicated package but this would be difficult to do without breaking packages or running a mass-rebuild for testing).
