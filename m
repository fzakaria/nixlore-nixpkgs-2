From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatcam: init at 8.5
Date: Sat, 29 Aug 2020 15:50:36 +0000
Message-ID: <95734.rc479662330@nixpkgs.nixlore.dev>
In-Reply-To: <95734.patch.10e5003d200f@nixpkgs.nixlore.dev>
References: <95734@nixpkgs.nixlore.dev> <95734.patch.10e5003d200f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95734#discussion_r479662330
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/flatcam/default.nix b/pkgs/applications/science/electronics/flatcam/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "flatcam";
> +  version = "8.5";
> +
> +  src = fetchFromBitbucket {
> +    owner = "jpcgt";
> +    repo = "${pname}";
> +    rev = "533afd6a1772857cb633c011b5e0a15b60b1e92e"; # 8.5 with Red Hat packaging.

Could you open an issue upstream to ask for tags? (of course this is not a blocker for this PR, more of a wishlist item)
