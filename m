From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mastodon: 3.3.0 -> 3.4.0
Date: Tue, 18 May 2021 08:44:45 +0000
Message-ID: <122287.rc634173318@nixpkgs.nixlore.dev>
In-Reply-To: <122287.rc633407742@nixpkgs.nixlore.dev>
References: <122287@nixpkgs.nixlore.dev> <122287.rc633407742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122287#discussion_r634173318
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/source.nix b/pkgs/servers/mastodon/source.nix
> @@ -2,10 +2,10 @@
>  { fetchgit, applyPatches }: let
>    src = fetchgit {
>      url = "https://github.com/tootsuite/mastodon.git";
> -    rev = "v3.3.0";
> -    sha256 = "17wvggvy5mmyf3f1i5v1hgvh6wjdhg9hb3wiyfaydx0slsg03qba";
> +    rev = "v3.4.0";

Using fetchFromGitHub is way faster because it can download a tarball instead of git cloning. Also you can just overwrite src with anything to track a fork which is way easier.
