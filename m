From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtss: init at 0.6.1
Date: Thu, 26 Nov 2020 23:07:43 +0000
Message-ID: <101431.rc531248970@nixpkgs.nixlore.dev>
In-Reply-To: <101431.patch.4004ed98f500@nixpkgs.nixlore.dev>
References: <101431@nixpkgs.nixlore.dev> <101431.patch.4004ed98f500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101431#discussion_r531248970
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/rtss/default.nix b/pkgs/development/tools/misc/rtss/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Freaky";
> +    repo = pname;
> +    rev = "dfbf8d060c82b4c55f5366a3654ae4ca398ede7c";
> +    sha256 = "1ij10kb4162q9rfwrflp3h9g2ldnxyd1qvjl5zdf1yagwijd1363";
> +  };
> +
> +  doCheck = false;

Can you comment why you added this?
