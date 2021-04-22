From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polybar: 3.5.2 -> 3.5.5
Date: Thu, 22 Apr 2021 08:57:54 +0000
Message-ID: <120021.rc618214248@nixpkgs.nixlore.dev>
In-Reply-To: <120021.patch.b9e04c759e07@nixpkgs.nixlore.dev>
References: <120021@nixpkgs.nixlore.dev> <120021.patch.b9e04c759e07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120021#discussion_r618214248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polybar/default.nix b/pkgs/applications/misc/polybar/default.nix
> @@ -79,8 +87,6 @@ stdenv.mkDerivation rec {
>        (if i3Support || i3GapsSupport then jsoncpp else null)
>        (if i3Support then i3 else null)
>        (if i3GapsSupport then i3-gaps else null)

Please replace this if then null with lib.optional(s).
