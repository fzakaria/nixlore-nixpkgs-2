From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sumo: init at 1.8.0
Date: Fri, 19 Mar 2021 15:04:46 +0000
Message-ID: <116849.rc597752565@nixpkgs.nixlore.dev>
In-Reply-To: <116849@nixpkgs.nixlore.dev>
References: <116849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116849#discussion_r597752565
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/sumo/default.nix b/pkgs/applications/science/misc/sumo/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  pname = "sumo";
> +  version = "1.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "eclipse";
> +    repo = "sumo";
> +    rev = "4820708f3db155db9001523cac05803ceadceeff";

why not using version, they dont tag releases ?
