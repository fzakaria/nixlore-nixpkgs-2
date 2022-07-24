From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-top: init at unstable-2017-10-16
Date: Sun, 24 Jul 2022 07:46:33 +0000
Message-ID: <180887.rc928212571@nixpkgs.nixlore.dev>
In-Reply-To: <180887.rc928165306@nixpkgs.nixlore.dev>
References: <180887@nixpkgs.nixlore.dev> <180887.rc928165306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180887#discussion_r928212571
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-top/default.nix b/pkgs/applications/misc/rofi-top/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "davatorium";
> +    repo = pname;
> +    rev = "9416addf91dd1bd25dfd5a8c5f1c7297c444408e";
> +    sha256 = "sha256-lNsmx1xirepITpUD30vpcs5slAQYQcvDW8FkA2K9JtU=";
> +  };
> +

Sure, I'll try for the cairo patch.
