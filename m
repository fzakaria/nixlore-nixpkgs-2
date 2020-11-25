From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Wed, 25 Nov 2020 12:39:21 +0000
Message-ID: <104662.rc530343259@nixpkgs.nixlore.dev>
In-Reply-To: <104662.rc528649251@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.rc528649251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r530343259
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/dirt/default.nix b/pkgs/applications/audio/dirt/default.nix
> @@ -1,19 +1,25 @@
> [...]
> -  name = "dirt-2018-01-01";
> +  pname = "dirt";
> +  version = "2018-01-01";
> +
>    src = fetchFromGitHub {
> -    repo = "Dirt";
>      owner = "tidalcycles";
> +    repo = "Dirt";

Here there is a problem: pname = "dirt" but repo="Dirt". Case-sentitiveness.
