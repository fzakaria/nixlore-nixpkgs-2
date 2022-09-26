From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxgtk32: init at 3.2.1
Date: Mon, 26 Sep 2022 09:23:55 +0000
Message-ID: <191729.rc979775702@nixpkgs.nixlore.dev>
In-Reply-To: <191729.patch.6ddbcccb6ee3@nixpkgs.nixlore.dev>
References: <191729@nixpkgs.nixlore.dev> <191729.patch.6ddbcccb6ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191729#discussion_r979775702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/wxGTK32.nix b/pkgs/development/libraries/wxwidgets/wxGTK32.nix
> @@ -0,0 +1,147 @@
> [...]
> +  version = "3.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "wxWidgets";
> +    repo = "wxWidgets";
> +    rev = "v${version}";
> +    hash = "sha256-wrrMR8McwJRIHTdmvaVP4DjumJMZ9Ik7WEUvD+tJCdM=";
> +    fetchSubmodules = true;

I don't want to vendor all those core libraries tbh https://github.com/wxWidgets/wxWidgets/blob/master/.gitmodules
