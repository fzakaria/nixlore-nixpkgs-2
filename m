From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elementary-planner: 2.6.9 -> 2.7
Date: Sun, 22 Aug 2021 15:50:48 +0000
Message-ID: <135307.rc693521240@nixpkgs.nixlore.dev>
In-Reply-To: <135307.rc693519852@nixpkgs.nixlore.dev>
References: <135307@nixpkgs.nixlore.dev> <135307.rc693519852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135307#discussion_r693521240
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/elementary-planner/default.nix b/pkgs/applications/office/elementary-planner/default.nix
> @@ -58,6 +60,8 @@ stdenv.mkDerivation rec {
>      sqlite
>      webkitgtk
>      libgdata # required by some dependency transitively

I'm not sure what's the rationale for this comment, as a matter of fact `libgdata` is listed as a direct dependency in [`meson.build`](https://github.com/alainm23/planner/blob/master/meson.build).
