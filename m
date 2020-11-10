From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LAStools: init at 201003
Date: Tue, 10 Nov 2020 09:32:27 +0000
Message-ID: <103253.rc520416031@nixpkgs.nixlore.dev>
In-Reply-To: <103253.patch.7ab97fdc443c@nixpkgs.nixlore.dev>
References: <103253@nixpkgs.nixlore.dev> <103253.patch.7ab97fdc443c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103253#discussion_r520416031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/LAStools/default.nix b/pkgs/development/libraries/LAStools/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  version = "201003";
> +  name = "LAStools-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "LAStools";
> +    repo = "LAStools";
> +    rev = "635b76b42cc4912762da31b92f875df5310e1714";

Are there tags upstream?
