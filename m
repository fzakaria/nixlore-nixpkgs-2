From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iceportal: init at 2021-11-15
Date: Tue, 06 Sep 2022 19:21:17 +0000
Message-ID: <144131.rc964087903@nixpkgs.nixlore.dev>
In-Reply-To: <144131.rc740364148@nixpkgs.nixlore.dev>
References: <144131@nixpkgs.nixlore.dev> <144131.rc740364148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144131#discussion_r964087903
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/iceportal/default.nix b/pkgs/tools/misc/iceportal/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +buildGoPackage rec {
> +  pname = "iceportal";
> +  version = "2021-11-1";
> +
> +  src = fetchFromGitHub {
> +    owner = "craftamap";
> +    repo = "${pname}-api";

Yes variable within there is completely accessible since it's a child.
