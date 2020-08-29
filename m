From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatcam: init at 8.5
Date: Sat, 29 Aug 2020 20:26:56 +0000
Message-ID: <95734.rc479687062@nixpkgs.nixlore.dev>
In-Reply-To: <95734.rc479662330@nixpkgs.nixlore.dev>
References: <95734@nixpkgs.nixlore.dev> <95734.rc479662330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95734#discussion_r479687062
X-GitHub-Login: trepetti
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

I can submit a PR to the stable branch, though, too. And maybe request an 8.5.1 tag.
