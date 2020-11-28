From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] QMPlay2: init at 20.07.04
Date: Sat, 28 Nov 2020 21:58:33 +0000
Message-ID: <105189.rc532111078@nixpkgs.nixlore.dev>
In-Reply-To: <105189.rc531820753@nixpkgs.nixlore.dev>
References: <105189@nixpkgs.nixlore.dev> <105189.rc531820753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105189#discussion_r532111078
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/qmplay2/default.nix b/pkgs/applications/video/qmplay2/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +, wrapQtAppsHook
> +}:
> +
> +let
> +  pname = "qmplay2";
> +  version = "20.07.04";
> +in stdenv.mkDerivation {
> +  inherit pname version;

See https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
