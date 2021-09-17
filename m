From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.plyer: init at 2.0.0
Date: Fri, 17 Sep 2021 20:51:45 +0000
Message-ID: <136902.rc711344106@nixpkgs.nixlore.dev>
In-Reply-To: <136902.rc711336166@nixpkgs.nixlore.dev>
References: <136902@nixpkgs.nixlore.dev> <136902.rc711336166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136902#discussion_r711344106
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plyer/default.nix b/pkgs/development/python-modules/plyer/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "plyer";
> +  version = "2.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "kivy";
> +    repo = "plyer";

whoops, did I accidentally resolve this earlier? Fixed now
