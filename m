From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon: 3.4.1 -> 3.4.4
Date: Mon, 29 Nov 2021 19:59:04 +0000
Message-ID: <144824.rc758692088@nixpkgs.nixlore.dev>
In-Reply-To: <144824.patch.e67685910d38@nixpkgs.nixlore.dev>
References: <144824@nixpkgs.nixlore.dev> <144824.patch.e67685910d38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144824#discussion_r758692088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/source.nix b/pkgs/servers/mastodon/source.nix
> @@ -2,8 +2,8 @@
>  { fetchgit, applyPatches }: let
>    src = fetchgit {

nit: this should use fetchFromGitHub which should download a archive which is faster and more reproducible.
