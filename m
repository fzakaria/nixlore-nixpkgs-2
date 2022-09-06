From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iceportal: init at 2021-11-15
Date: Tue, 06 Sep 2022 18:24:36 +0000
Message-ID: <144131.rc964037768@nixpkgs.nixlore.dev>
In-Reply-To: <144131.rc740364148@nixpkgs.nixlore.dev>
References: <144131@nixpkgs.nixlore.dev> <144131.rc740364148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144131#discussion_r964037768
X-GitHub-Login: onny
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

Is this actually resolved? Having the variable in repo doesn't seem right
