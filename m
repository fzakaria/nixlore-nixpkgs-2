From: "roman" <roman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] locate-dominating-file: init 0.0.1
Date: Wed, 18 Jan 2023 17:11:10 +0000
Message-ID: <210256.rc1073823273@nixpkgs.nixlore.dev>
In-Reply-To: <210256.rc1073760531@nixpkgs.nixlore.dev>
References: <210256@nixpkgs.nixlore.dev> <210256.rc1073760531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210256#discussion_r1073823273
X-GitHub-Login: roman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/locate-dominating-file/default.nix b/pkgs/tools/misc/locate-dominating-file/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +stdenvNoCC.mkDerivation {
> +  pname = "locate-dominating-file";
> +  inherit version;
> +  src = fetchFromGitHub {
> +    owner  = "roman";
> +    repo   = "locate-dominating-file";
> +    rev    = version;
> +    sha256 = "sha256-gwh6fAw7BV7VFIkQN02QIhK47uxpYheMk64UeLyp2IY=";

:facepalm: I copy pasted that from the previous file without running `nixpkgs-fmt`, done that now
