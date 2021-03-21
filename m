From: "mtreca" <mtreca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sumo: init at 1.8.0
Date: Sun, 21 Mar 2021 13:01:31 +0000
Message-ID: <116849.rc598276364@nixpkgs.nixlore.dev>
In-Reply-To: <116849.rc597903303@nixpkgs.nixlore.dev>
References: <116849@nixpkgs.nixlore.dev> <116849.rc597903303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116849#discussion_r598276364
X-GitHub-Login: mtreca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/networking/sumo/default.nix b/pkgs/applications/science/networking/sumo/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  pname = "sumo";
> +  version = "1_8_0";
> +
> +  src = fetchFromGitHub {
> +    owner = "eclipse";
> +    repo = "sumo";
> +    rev = "v${version}";

Shouldn't it be `replaceStrings ["."] ["_"]`? Nice solution though
