From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.mpv-playlistmanager: init at unstable-2021-03-09
Date: Tue, 20 Apr 2021 16:55:33 +0000
Message-ID: <119898.rc616872090@nixpkgs.nixlore.dev>
In-Reply-To: <119898.patch.388c01875c9e@nixpkgs.nixlore.dev>
References: <119898@nixpkgs.nixlore.dev> <119898.patch.388c01875c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119898#discussion_r616872090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpv-playlistmanager.nix b/pkgs/applications/video/mpv/scripts/mpv-playlistmanager.nix
> @@ -0,0 +1,37 @@
> +{ lib, stdenvNoCC, fetchFromGitHub, youtube-dl }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "mpv-playlistmanager";
> +  version = "unstable-09-03-2021";

```suggestion
  version = "unstable-2021-03-09";
```
