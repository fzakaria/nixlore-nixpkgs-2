From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Fri, 22 Jul 2022 12:07:32 +0000
Message-ID: <181963.rc927587321@nixpkgs.nixlore.dev>
In-Reply-To: <181963.rc923959409@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev> <181963.rc923959409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#discussion_r927587321
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/ble.sh/default.nix b/pkgs/shells/bash/ble.sh/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  name = "ble.sh";
> +  version = "0.3.3";
> +
> +  nativeBuildInputs = [ git ];
> +
> +  src = fetchgit {
> +    url = "https://github.com/akinomyoga/ble.sh.git";
> +    rev = "refs/tags/v0.3.3";

Then fetchFromGitHub must be used with leaveDotGit. Also substitute the version number
